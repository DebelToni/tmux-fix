#!/bin/sh
# Run tmux's upstream mode-mutation regression in a fully private namespace.
#
# This is intentionally separate from stress-real-input.sh: the upstream test
# has a fixed, known topology sequence that exposed a stock 3.6b SIGSEGV in
# window_tree_build while join-pane resizes a pane in tree mode.
#
# Every server started by the regression has a label under a unique TMUX_TMPDIR
# and is launched with TMUX/TMUX_PANE removed. Its cleanup can therefore never
# resolve to the caller's default tmux server.
#
# Usage:
#   tools/run-mode-mutation-regress.sh [tmux-binary] [output-directory]

set -u

SCRIPT_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd)
ROOT_DIR=$(CDPATH= cd "$SCRIPT_DIR/.." && pwd)
TMUX_BIN=${1:-/opt/homebrew/bin/tmux}
OUTDIR=${2:-"$ROOT_DIR/incidents/mode-mutation-$(date '+%Y-%m-%d-%H%M%S')"}
REGRESSION="$ROOT_DIR/tmux-src/regress/mode-mutation.sh"

if [ ! -x "$TMUX_BIN" ]; then
	echo "tmux binary is not executable: $TMUX_BIN" >&2
	exit 64
fi
TMUX_BIN_DIR=$(CDPATH= cd "$(dirname "$TMUX_BIN")" && pwd) || exit 64
TMUX_BIN="$TMUX_BIN_DIR/$(basename "$TMUX_BIN")"
if [ ! -f "$REGRESSION" ]; then
	echo "missing upstream regression: $REGRESSION" >&2
	exit 66
fi
if ! mkdir -p "$OUTDIR"; then
	echo "cannot create output directory: $OUTDIR" >&2
	exit 73
fi
OUTDIR=$(CDPATH= cd "$OUTDIR" && pwd) || exit 73
RUN=$(umask 077 && mktemp -d /private/tmp/tmux-mode-mutation.XXXXXX) || {
	echo "cannot create private tmux runtime directory" >&2
	exit 73
}
if ! mkdir "$RUN/home"; then
	echo "cannot create private HOME" >&2
	exit 73
fi

HOME_DIR="$RUN/home"
LOG="$OUTDIR/run.log"
START_MARK="$OUTDIR/started-at"
ORIGINAL_HOME=${HOME:-}
TEST_RC=unknown

: > "$START_MARK"

say()
{
	line="$(date '+%F %T') $*"
	printf '%s\n' "$line" >> "$LOG"
	printf '%s\n' "$line" >&2
}

kill_private_label()
{
	label=$1
	env -u TMUX -u TMUX_PANE HOME="$HOME_DIR" TMUX_TMPDIR="$RUN" \
	    "$TMUX_BIN" -L "$label" -f /dev/null kill-server >> "$LOG" 2>&1 || :
}

collect_evidence()
{
	if [ -n "$ORIGINAL_HOME" ]; then
		for crash_dir in "$ORIGINAL_HOME/Library/Logs/DiagnosticReports" \
		    "$ORIGINAL_HOME/Library/Logs/DiagnosticReports/Retired"; do
			[ -d "$crash_dir" ] || continue
			find "$crash_dir" -type f -name 'tmux-*.ips' -newer "$START_MARK" \
			    -exec cp {} "$OUTDIR/" \; 2>> "$LOG" || :
		done
	fi
}

snapshot()
{
	{
		echo "runtime=$RUN"
		echo "binary=$TMUX_BIN"
		echo "binary_version=$($TMUX_BIN -V 2>&1)"
		echo "regression=$REGRESSION"
		echo "test_exit=$TEST_RC"
		echo "--- private socket files ---"
		find "$RUN" -type s -print 2>&1 || :
	} > "$OUTDIR/summary.txt"
}

cleanup()
{
	status=$?
	trap - 0 HUP INT TERM
	# The regression normally performs this itself; this is only interruption
	# hardening, and both labels live below the fresh TMUX_TMPDIR above.
	kill_private_label test
	kill_private_label test2
	sleep 1
	collect_evidence
	snapshot
	say "finished status=$status test_exit=$TEST_RC output=$OUTDIR"
	exit "$status"
}

trap cleanup 0 HUP INT TERM

say "starting isolated upstream mode-mutation regression"
say "binary=$TMUX_BIN runtime=$RUN"

env -u TMUX -u TMUX_PANE HOME="$HOME_DIR" TMUX_TMPDIR="$RUN" \
	TEST_TMUX="$TMUX_BIN" sh "$REGRESSION" > "$OUTDIR/test-output.txt" 2>&1
TEST_RC=$?
say "regression exited rc=$TEST_RC"
exit "$TEST_RC"
