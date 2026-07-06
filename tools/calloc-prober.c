/*
 * calloc-prober.c — standalone reproducer hunting for calloc() returning
 * non-zeroed memory on macOS 26 (xzone malloc), mimicking tmux's grid
 * allocation pattern from the grid_free_line crash investigation
 * (tmux/tmux#5302 #4962 #4777).
 *
 * tmux pattern per copy-mode cycle with a big scrollback:
 *   - calloc a ~600-800KB linedata array (grid_create)
 *   - fill it with grid_line structs: heap pointers at offset 0 mod 40
 *   - alloc/free thousands of small celldata blocks
 *   - free the big array (grid_destroy)
 *   - base grid linedata also grows via realloc as history scrolls
 *
 * If calloc ever hands back a block containing old data, we print the
 * evidence and abort. Run for hours; also try under memory pressure
 * (`memory_pressure -l warn` in another terminal).
 *
 * Build: cc -O2 -Wall -o calloc-prober calloc-prober.c
 * Run:   ./calloc-prober [seconds=86400]
 */

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <stdint.h>
#include <time.h>
#include <unistd.h>
#include <malloc/malloc.h>

struct fake_grid_line {		/* 40 bytes, like tmux struct grid_line */
	void		*celldata;
	uint32_t	 cellused;
	uint32_t	 cellsize;
	void		*extddata;
	uint32_t	 extdsize;
	int32_t		 flags;
	int64_t		 time;
};

#define NSMALL 512

int
main(int argc, char **argv)
{
	time_t			 end;
	unsigned long long	 iter = 0, checked_bytes = 0;
	unsigned		 i, j, nlines;
	struct fake_grid_line	*big[8] = { NULL };
	unsigned		 bigidx = 0;
	void			*small[NSMALL] = { NULL };
	char			*grow = NULL;
	size_t			 growsz = 0;
	uint64_t		*q;
	size_t			 k, words;

	end = time(NULL) + (argc > 1 ? atoi(argv[1]) : 86400);
	srandom((unsigned)getpid() ^ (unsigned)time(NULL));

	while (time(NULL) < end) {
		iter++;

		/* Clone-grid style block: 10k-25k lines of 40 bytes. */
		nlines = 10000 + random() % 15000;
		if (big[bigidx % 8] != NULL)
			free(big[bigidx % 8]);
		big[bigidx % 8] = calloc(nlines, sizeof(struct fake_grid_line));
		if (big[bigidx % 8] == NULL)
			abort();

		/* Verify calloc really zeroed it. */
		q = (uint64_t *)big[bigidx % 8];
		words = nlines * sizeof(struct fake_grid_line) / 8;
		for (k = 0; k < words; k++) {
			if (q[k] != 0) {
				fprintf(stderr,
				    "DIRTY CALLOC iter=%llu block=%p "
				    "msize=%zu word[%zu]=%016llx\n",
				    iter, (void *)q, malloc_size(q), k,
				    (unsigned long long)q[k]);
				for (j = 0; j < 16 && k + j < words; j++)
					fprintf(stderr, "  +%zu: %016llx\n",
					    (k + j) * 8,
					    (unsigned long long)q[k + j]);
				fflush(stderr);
				abort();
			}
		}
		checked_bytes += words * 8;

		/* Fill with plausible grid_line contents. */
		for (i = 0; i < nlines; i++) {
			struct fake_grid_line *gl = &big[bigidx % 8][i];
			gl->celldata = small[i % NSMALL] != NULL ?
			    small[i % NSMALL] : (void *)(0x600000000000ULL +
			    (random() & 0xffffff0));
			gl->cellused = 80;
			gl->cellsize = 120;
			gl->extddata = NULL;
			gl->extdsize = 0;
			gl->flags = 1;
			gl->time = time(NULL);
		}
		bigidx++;

		/* Small celldata-like churn. */
		for (i = 0; i < NSMALL; i++) {
			if (small[i] != NULL && (random() & 3) == 0) {
				free(small[i]);
				small[i] = NULL;
			}
			if (small[i] == NULL && (random() & 1))
				small[i] = malloc(8 + random() % 480);
		}

		/* Base-grid style realloc growth then release. */
		if (grow == NULL || growsz > 900000) {
			free(grow);
			grow = NULL;
			growsz = 4096;
		}
		growsz += 16384 + random() % 65536;
		grow = realloc(grow, growsz);
		memset(grow + (growsz > 32768 ? growsz - 32768 : 0), 0xC5,
		    growsz > 32768 ? 32768 : growsz);

		if (iter % 5000 == 0) {
			printf("iter=%llu checked=%.1f GB ok\n", iter,
			    checked_bytes / 1e9);
			fflush(stdout);
		}
	}
	printf("DONE iter=%llu checked=%.1f GB, no dirty calloc seen\n",
	    iter, checked_bytes / 1e9);
	return (0);
}
