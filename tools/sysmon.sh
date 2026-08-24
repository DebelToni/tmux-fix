#!/bin/sh
# sysmon.sh — periodic system-context sampler for the tmux crash hunt.
#
# The 4h synthetic runs never reproduced the corruption; the working
# theory is it needs real-world conditions (days of uptime, sleep/wake
# cycles, memory pressure). This logs exactly those, one line per
# sample, so the next incident can be correlated: "what was the system
# doing in the minutes before the crash?"
#
# Per line: memory pressure level (1=normal 2=warn 4=critical), free +
# compressor-held memory, swap, tmux server RSS, time since last
# sleep/wake transition. Sleeps also show up as TIME-GAP lines when a
# sample interval stretches.
#
# Usage (normally started by run-quarantined-tmux.sh):
#   sysmon.sh <tmux-server-pid> [logfile] [interval-seconds]
# Exits when the server pid disappears. Refuses to double-start via
# ~/.tmux-sysmon.pid.
set -u

SERVER_PID="${1:?usage: sysmon.sh <tmux-server-pid> [logfile] [interval]}"
LOG="${2:-$HOME/.tmux-sysmon.log}"
INTERVAL="${3:-300}"
PIDFILE="$HOME/.tmux-sysmon.pid"

if [ -f "$PIDFILE" ] && kill -0 "$(cat "$PIDFILE")" 2>/dev/null; then
	echo "sysmon already running (pid $(cat "$PIDFILE"))" >&2
	exit 0
fi
echo $$ >"$PIDFILE"

PAGESZ=$(sysctl -n hw.pagesize 2>/dev/null || echo 16384)
BOOT=$(sysctl -n kern.boottime | sed 's/.*{ sec = \([0-9]*\).*/\1/')

log() {
	printf '%s %s\n' "$(date '+%Y-%m-%dT%H:%M:%S%z')" "$*" >>"$LOG"
}

log "sysmon start server_pid=$SERVER_PID interval=${INTERVAL}s" \
    "boot=$(date -r "$BOOT" '+%Y-%m-%dT%H:%M:%S')" \
    "os=$(sw_vers -productVersion 2>/dev/null)" \
    "server_bin=$(ps -o comm= -p "$SERVER_PID" 2>/dev/null)"

LAST_SAMPLE=$(date +%s)
LAST_WAKE=""
while kill -0 "$SERVER_PID" 2>/dev/null; do
	sleep "$INTERVAL"
	NOW=$(date +%s)

	# A stretched interval means the machine slept (or heavy stall).
	if [ $((NOW - LAST_SAMPLE)) -gt $((INTERVAL * 2)) ]; then
		log "TIME-GAP ${LAST_SAMPLE}->${NOW}" \
		    "($(((NOW - LAST_SAMPLE) / 60)) min; sleep/suspend likely)"
	fi
	LAST_SAMPLE=$NOW

	# Kernel's own record of the last wake, precise even if we missed it.
	WAKE=$(sysctl -n kern.waketime 2>/dev/null |
	    sed 's/.*{ sec = \([0-9]*\).*/\1/')
	if [ -n "$WAKE" ] && [ "$WAKE" != "$LAST_WAKE" ]; then
		[ -n "$LAST_WAKE" ] && log "WAKE at" \
		    "$(date -r "$WAKE" '+%Y-%m-%dT%H:%M:%S')"
		LAST_WAKE=$WAKE
	fi

	PRESSURE=$(sysctl -n kern.memorystatus_vm_pressure_level 2>/dev/null)
	FREE=$(vm_stat | awk -v p="$PAGESZ" \
	    '/Pages free/ {gsub("\\.",""); print int($3*p/1048576)}')
	COMP=$(vm_stat | awk -v p="$PAGESZ" \
	    '/occupied by compressor/ {gsub("\\.",""); print int($5*p/1048576)}')
	SWAP=$(sysctl -n vm.swapusage | tr -d ' ')
	RSS=$(ps -o rss= -p "$SERVER_PID" 2>/dev/null | tr -d ' ')
	UP_H=$(( (NOW - BOOT) / 3600 ))

	log "pressure=$PRESSURE free_mb=$FREE compressor_mb=$COMP" \
	    "swap=$SWAP server_rss_kb=${RSS:-gone} uptime_h=$UP_H"
done

log "sysmon exit: tmux server $SERVER_PID gone"
rm -f "$PIDFILE"
