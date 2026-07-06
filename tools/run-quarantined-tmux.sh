#!/bin/sh
# run-quarantined-tmux.sh — start (or attach to) a tmux server with the
# libquarantine.dylib free-quarantine interposer loaded, for hunting the
# grid_free_line copy-mode crash on the DAILY tmux server.
#
# What it does:
#  - Loads the interposer only into the tmux client+server (fresh server).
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
	echo "WARNING: a tmux server is already running; the quarantine" >&2
	echo "only loads into a FRESH server (tmux kill-server first)." >&2
fi

"$TMUX_BIN" start-server \; \
    set-environment -g -r DYLD_INSERT_LIBRARIES \; \
    set-environment -g -r QUAR_LOG 2>/dev/null

unset DYLD_INSERT_LIBRARIES QUAR_LOG
exec "$TMUX_BIN" new-session -A -s main
