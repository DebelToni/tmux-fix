/*
 * quarantine.c — free() quarantine interposer for hunting the tmux
 * grid_free_line crash (tmux/tmux#5302, #4962, #4777).
 *
 * Theory being tested: a freed large linedata block (~600KB, one per
 * copy-mode enter/exit with big history) is written through a stale
 * pointer while it sits in libmalloc's large cache, then handed back by
 * calloc() still dirty, so the next copy-mode entry frees garbage
 * "celldata" pointers and libmalloc aborts.
 *
 * This library interposes free() and realloc(). Blocks >= QUAR_THRESHOLD
 * bytes are not returned to libmalloc immediately: they are made
 * PROT_NONE and parked in a FIFO quarantine. Any stale read or write
 * hits SIGSEGV/SIGBUS *at the culprit instruction*, and the signal
 * handler stamps ~/.tmux-quarantine.log before the default crash report
 * is produced. When the quarantine exceeds QUAR_MAXBYTES the oldest
 * block is unprotected and really freed.
 *
 * Side effect: while active, big blocks never recycle through calloc,
 * so if the theory is right the copy-mode crash should stop too
 * (mitigation), and any culprit write gets caught red-handed.
 *
 * Build:
 *   cc -O2 -Wall -dynamiclib -o libquarantine.dylib quarantine.c
 * Use (fresh tmux server only):
 *   DYLD_INSERT_LIBRARIES=$PWD/libquarantine.dylib tmux -L main new -A
 * Tunables (environment):
 *   QUAR_THRESHOLD (bytes, default 131072)
 *   QUAR_MAXBYTES  (bytes, default 268435456)
 *   QUAR_LOG       (path, default $HOME/.tmux-quarantine.log)
 */

#include <errno.h>
#include <fcntl.h>
#include <malloc/malloc.h>
#include <mach/vm_page_size.h>
#include <pthread.h>
#include <signal.h>
#include <stdarg.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>
#include <unistd.h>

#define DYLD_INTERPOSE(_replacement, _replacee)				\
	__attribute__((used)) static struct {				\
		const void	*replacement;				\
		const void	*replacee;				\
	} _interpose_##_replacee					\
	__attribute__((section("__DATA,__interpose"))) = {		\
		(const void *)(unsigned long)&_replacement,		\
		(const void *)(unsigned long)&_replacee		\
	};

#define QUAR_SLOTS 512

struct quar_entry {
	void	*ptr;
	size_t	 size;		/* malloc_size at free time */
	void	*prot;		/* interior page-aligned span */
	size_t	 prot_size;
	time_t	 freed_at;
};

static struct quar_entry	 quar_ring[QUAR_SLOTS];
static unsigned			 quar_head;	/* next insert */
static unsigned			 quar_tail;	/* oldest live */
static size_t			 quar_bytes;
static size_t			 quar_threshold = 128 * 1024;
static size_t			 quar_maxbytes = 256UL * 1024 * 1024;
static int			 quar_logfd = -1;
static int			 quar_verbose;
static pthread_mutex_t		 quar_lock = PTHREAD_MUTEX_INITIALIZER;
static struct sigaction		 quar_old_segv, quar_old_bus;

static void
quar_log(const char *fmt, ...)
{
	char	buf[1024];
	va_list	ap;
	int	n;

	if (quar_logfd == -1)
		return;
	n = snprintf(buf, sizeof buf, "%lld pid=%ld ", (long long)time(NULL),
	    (long)getpid());
	va_start(ap, fmt);
	n += vsnprintf(buf + n, sizeof buf - n, fmt, ap);
	va_end(ap);
	if (n > (int)sizeof buf - 2)
		n = sizeof buf - 2;
	buf[n++] = '\n';
	write(quar_logfd, buf, n);
}

static void
quar_evict_oldest_locked(void)
{
	struct quar_entry	*e = &quar_ring[quar_tail % QUAR_SLOTS];

	if (quar_tail == quar_head)
		return;
	mprotect(e->prot, e->prot_size, PROT_READ | PROT_WRITE);
	quar_bytes -= e->size;
	/* dyld does not interpose calls made from the interposing image. */
	free(e->ptr);
	e->ptr = NULL;
	e->size = 0;
	quar_tail++;
}

/* Returns 1 if the block was quarantined, 0 for passthrough. */
static int
quar_try_quarantine(void *ptr)
{
	size_t			 size, mask = vm_page_size - 1;
	uintptr_t		 pstart, pend;
	struct quar_entry	*e;

	if (ptr == NULL)
		return (0);
	size = malloc_size(ptr);
	if (size < quar_threshold)
		return (0);

	/*
	 * Blocks are not necessarily page aligned (xzone medium sizes).
	 * Protect the interior page-aligned span only; head/tail pages
	 * may be shared with live neighbours and must stay writable.
	 */
	pstart = ((uintptr_t)ptr + mask) & ~mask;
	pend = ((uintptr_t)ptr + size) & ~mask;
	if (pend <= pstart)
		return (0);

	pthread_mutex_lock(&quar_lock);
	while (quar_head != quar_tail &&
	    (quar_head - quar_tail >= QUAR_SLOTS - 1 ||
	    quar_bytes + size > quar_maxbytes))
		quar_evict_oldest_locked();
	if (size > quar_maxbytes) {
		/* Single block over the cap: do not quarantine it. */
		pthread_mutex_unlock(&quar_lock);
		return (0);
	}
	e = &quar_ring[quar_head % QUAR_SLOTS];
	e->ptr = ptr;
	e->size = size;
	e->prot = (void *)pstart;
	e->prot_size = pend - pstart;
	e->freed_at = time(NULL);
	quar_head++;
	quar_bytes += size;
	if (mprotect(e->prot, e->prot_size, PROT_NONE) != 0) {
		/* Cannot protect: give it straight back. */
		quar_bytes -= size;
		e->ptr = NULL;
		quar_head--;
		pthread_mutex_unlock(&quar_lock);
		return (0);
	}
	/*
	 * A busy server can quarantine thousands of blocks per second
	 * (buffer churn), which once produced a 13GB log. Log the first
	 * few and then only every 1000th unless QUAR_VERBOSE is set.
	 */
	if (quar_verbose || quar_head <= 10 || quar_head % 1000 == 0)
		quar_log("quarantine %p %zu prot=%p/%zu "
		    "(#%u, total %zu in %u blocks)", ptr, size, e->prot,
		    e->prot_size, quar_head, quar_bytes,
		    quar_head - quar_tail);
	pthread_mutex_unlock(&quar_lock);
	return (1);
}

static int
quar_ptr_in_quarantine(const void *addr, struct quar_entry *out)
{
	unsigned	i;

	for (i = quar_tail; i != quar_head; i++) {
		struct quar_entry *e = &quar_ring[i % QUAR_SLOTS];
		if (e->ptr != NULL && addr >= e->ptr &&
		    (const char *)addr < (char *)e->ptr + e->size) {
			*out = *e;
			return (1);
		}
	}
	return (0);
}

static void
quar_fault_handler(int sig, siginfo_t *si, void *uap)
{
	struct quar_entry	 e;
	struct sigaction	*old;

	/* Async-signal-safety is imperfect here; we are crashing anyway. */
	if (si != NULL && quar_ptr_in_quarantine(si->si_addr, &e)) {
		quar_log("CAUGHT stale access: fault addr %p sig %d in "
		    "quarantined block %p (%zu bytes, freed at %lld, "
		    "offset %ld). Crash report stack = culprit.",
		    si->si_addr, sig, e.ptr, e.size,
		    (long long)e.freed_at,
		    (long)((char *)si->si_addr - (char *)e.ptr));
		if (quar_logfd != -1)
			fsync(quar_logfd);
	}
	/* Restore previous/default disposition and re-raise. */
	old = (sig == SIGBUS) ? &quar_old_bus : &quar_old_segv;
	if (sigaction(sig, old, NULL) != 0)
		signal(sig, SIG_DFL);
	raise(sig);
	(void)uap;
}

static unsigned long long	 quar_stat_frees, quar_stat_quarantined;
static unsigned long long	 quar_stat_null, quar_stat_unaligned;
static unsigned long long	 quar_stat_small, quar_stat_big;

static void
my_free(void *ptr)
{
	quar_stat_frees++;
	if (ptr == NULL)
		quar_stat_null++;
	else if (malloc_size(ptr) < quar_threshold)
		quar_stat_small++;
	else
		quar_stat_big++;
	if (quar_try_quarantine(ptr)) {
		quar_stat_quarantined++;
		return;
	}
	free(ptr);
}

__attribute__((destructor)) static void
quar_fini(void)
{
	quar_log("stats: frees=%llu quarantined=%llu null=%llu "
	    "unaligned=%llu small=%llu big=%llu live_bytes=%zu",
	    quar_stat_frees, quar_stat_quarantined, quar_stat_null,
	    quar_stat_unaligned, quar_stat_small, quar_stat_big, quar_bytes);
}

static void *
my_realloc(void *ptr, size_t size)
{
	void	*np;
	size_t	 old;

	if (ptr == NULL)
		return (realloc(ptr, size));
	old = malloc_size(ptr);
	if (old < quar_threshold)
		return (realloc(ptr, size));

	np = malloc(size);
	if (np == NULL)
		return (NULL);
	memcpy(np, ptr, old < size ? old : size);
	if (!quar_try_quarantine(ptr))
		free(ptr);
	return (np);
}

DYLD_INTERPOSE(my_free, free)
DYLD_INTERPOSE(my_realloc, realloc)

/*
 * The tmux server is a fork of the first client, so it never re-runs the
 * constructor and (until now) never proved in the log that it was armed.
 * Stamp every fork child; the line whose pid matches the long-lived
 * server is the arming proof (pane children exec away right after).
 */
static void
quar_atfork_child(void)
{
	quar_log("quarantine active in fork child of %ld (%s) "
	    "threshold=%zu maxbytes=%zu", (long)getppid(), getprogname(),
	    quar_threshold, quar_maxbytes);
}

__attribute__((constructor)) static void
quar_init(void)
{
	const char		*s, *home = getenv("HOME");
	char			 path[1024];
	struct sigaction	 sa;

	if (getenv("QUAR_VERBOSE") != NULL)
		quar_verbose = 1;
	if ((s = getenv("QUAR_THRESHOLD")) != NULL)
		quar_threshold = strtoull(s, NULL, 10);
	if ((s = getenv("QUAR_MAXBYTES")) != NULL)
		quar_maxbytes = strtoull(s, NULL, 10);
	if ((s = getenv("QUAR_LOG")) != NULL)
		snprintf(path, sizeof path, "%s", s);
	else
		snprintf(path, sizeof path, "%s/.tmux-quarantine.log",
		    home == NULL ? "/tmp" : home);
	quar_logfd = open(path, O_WRONLY | O_APPEND | O_CREAT, 0644);

	memset(&sa, 0, sizeof sa);
	sa.sa_sigaction = quar_fault_handler;
	sa.sa_flags = SA_SIGINFO;
	sigemptyset(&sa.sa_mask);
	sigaction(SIGSEGV, &sa, &quar_old_segv);
	sigaction(SIGBUS, &sa, &quar_old_bus);

	pthread_atfork(NULL, NULL, quar_atfork_child);

	quar_log("quarantine active in %s threshold=%zu maxbytes=%zu",
	    getprogname(), quar_threshold, quar_maxbytes);
}
