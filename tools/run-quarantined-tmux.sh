#!/bin/sh
# run-quarantined-tmux.sh — start a fresh tmux server with the
# libquarantine.dylib free-quarantine interposer loaded, for hunting the
# grid_free_line copy-mode crash on the DAILY tmux server.
#
# What it does:
#  - Loads the interposer into a fresh tmux server and refuses existing servers.
#  - Removes DYLD_/QUAR_ variables from the tmux global environment so
#    the programs running inside panes do NOT inherit the interposer.
#  - Freed blocks >= 128KB (grid linedata arrays) are made inaccessible
#    for a while instead of being recycled:
#      * a stale write => immediate crash AT THE BUG with a note in
#        ~/.tmux-quarantine.log ("CAUGHT stale access ...") and a normal
#        macOS crash report pointing at the culprit code;
#      * dirty-block recycling through calloc becomes impossible, so if
#        the theory from analysis-2026-07-06.md is right, the copy-mode
#        crash should simply stop happening while this is active.
#
# Cost: up to QUAR_MAXBYTES (default 256MB) of freed memory is parked.
#
# Usage:
#   ./run-quarantined-tmux.sh                    # stock Homebrew tmux
#   TMUX_BIN=.../install/master-debug/bin/tmux ./run-quarantined-tmux.sh
set -u

DIR="$(cd "$(dirname "$0")" && pwd)"
TMUX_BIN="${TMUX_BIN:-/opt/homebrew/bin/tmux}"
export DYLD_INSERT_LIBRARIES="$DIR/libquarantine.dylib"
export QUAR_LOG="${QUAR_LOG:-$HOME/.tmux-quarantine.log}"

if [ ! -f "$DIR/libquarantine.dylib" ]; then
	echo "build it first: cc -O2 -Wall -dynamiclib" \
	    "-o $DIR/libquarantine.dylib $DIR/quarantine.c" >&2
	exit 1
fi

if "$TMUX_BIN" list-sessions >/dev/null 2>&1; then
	echo "ERROR: a tmux server is already running; quarantine only" >&2
	echo "loads into a fresh server. Run: tmux kill-server" >&2
	exit 1
fi

BOOT_SESSION="__quarantine_boot_$$"
"$TMUX_BIN" new-session -d -s "$BOOT_SESSION" 'sleep 3600' \; \
    set-environment -g -r DYLD_INSERT_LIBRARIES \; \
    set-environment -g -r QUAR_LOG \; \
    set-environment -g -r QUAR_THRESHOLD \; \
    set-environment -g -r QUAR_MAXBYTES \; \
    set-environment -g -r QUAR_VERBOSE \; \
    new-session -d -s main \; \
    kill-session -t "$BOOT_SESSION"

unset DYLD_INSERT_LIBRARIES QUAR_LOG QUAR_THRESHOLD QUAR_MAXBYTES QUAR_VERBOSE

# VERIFY the server is really armed: on 2026-07-07 a launcher bug let the
# long-lived server start without the interposer and a crash was lost.
# Never trust, always check the server's loaded images.
SERVER_PID="$("$TMUX_BIN" display-message -p '#{pid}' 2>/dev/null)"
if [ -z "$SERVER_PID" ]; then
	echo "ERROR: server did not start" >&2
	exit 1
fi
if ! lsof -p "$SERVER_PID" 2>/dev/null | grep -q libquarantine.dylib; then
	echo "ERROR: server pid $SERVER_PID is NOT armed (libquarantine.dylib" >&2
	echo "not loaded). Killing it so an unarmed trap can't run silently." >&2
	"$TMUX_BIN" kill-server
	exit 1
fi
"$TMUX_BIN" set-option -g @forensic_armed 1
echo "armed: server pid $SERVER_PID, binary $TMUX_BIN" >&2

# System-context sampler (memory pressure, sleep/wake, uptime) so the
# next incident can be correlated; exits by itself when the server dies.
nohup "$DIR/sysmon.sh" "$SERVER_PID" >/dev/null 2>&1 &

exec "$TMUX_BIN" attach-session -t main
