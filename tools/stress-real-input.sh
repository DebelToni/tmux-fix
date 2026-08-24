#!/bin/sh
# stress-real-input.sh -- isolated tmux crash reproducer with real mouse input.
#
# The older stress-copy-mode.sh issues tmux commands directly. This runner uses
# a nested, independently socketed tmux server: an outer pane owns a real PTY
# client for the inner server, and literal SGR wheel packets are sent into that
# PTY. Resizing the outer window sends SIGWINCH to the inner client, exercising
# the client resize -> server reflow path too.
#
# Safety invariants:
#   * every tmux command uses one of two absolute private -S socket paths;
#   * inherited TMUX/TMUX_PANE are removed for every such command;
#   * the server PID, socket, session, pane and window are discovered, recorded
#     and checked before stress and before cleanup;
#   * no user config, plugins, logs, or HOME are used by either test server.
#
# Usage:
#   tools/stress-real-input.sh [tmux-binary] [duration-seconds] [output-dir]

set -u

SCRIPT_DIR=$(CDPATH= cd "$(dirname "$0")" && pwd)
ROOT_DIR=$(CDPATH= cd "$SCRIPT_DIR/.." && pwd)
TMUX_BIN=${1:-/opt/homebrew/bin/tmux}
DURATION=${2:-1800}
OUTDIR=${3:-"$ROOT_DIR/incidents/real-input-$(date '+%Y-%m-%d-%H%M%S')"}
WORKLOAD="$SCRIPT_DIR/tmux-real-input-workload.sh"
PROFILE=${TMUX_STRESS_PROFILE:-clone}

WIDTH=200
HEIGHT=50
WHEEL_BURST=24

case "$PROFILE" in
clone)
	HISTORY_LIMIT=20000
	MIN_HISTORY=15000
	CHURN_EVERY=83
	CHURN_PAUSE=1
	;;
trim)
	# Upstream's current hypothesis targets grid-line deletion/clearing.
	# 512 keeps that pressure high while a 50-row pane crosses 409 grid lines.
	HISTORY_LIMIT=512
	MIN_HISTORY=480
	CHURN_EVERY=17
	CHURN_PAUSE=0.25
	;;
mutation)
	# Mirrors the upstream mode-mutation regression: alter a window's topology
	# while its primary pane is in copy mode, exercising stale-mode lifetimes.
	HISTORY_LIMIT=20000
	MIN_HISTORY=15000
	CHURN_EVERY=83
	CHURN_PAUSE=1
	MUTATION_EVERY=7
	;;
*)
	echo "TMUX_STRESS_PROFILE must be clone, trim, or mutation" >&2
	exit 64
	;;
esac

case "$DURATION" in
''|*[!0-9]*)
	echo "duration must be a positive integer in seconds" >&2
	exit 64
	;;
esac
if [ "$DURATION" -le 0 ]; then
	echo "duration must be a positive integer in seconds" >&2
	exit 64
fi
if [ ! -x "$TMUX_BIN" ]; then
	echo "tmux binary is not executable: $TMUX_BIN" >&2
	exit 64
fi
TMUX_BIN_DIR=$(CDPATH= cd "$(dirname "$TMUX_BIN")" && pwd) || exit 64
TMUX_BIN="$TMUX_BIN_DIR/$(basename "$TMUX_BIN")"
if [ ! -x "$WORKLOAD" ]; then
	echo "workload is not executable: $WORKLOAD" >&2
	exit 64
fi

if ! mkdir -p "$OUTDIR"; then
	echo "cannot create output directory: $OUTDIR" >&2
	exit 73
fi
OUTDIR=$(CDPATH= cd "$OUTDIR" && pwd) || exit 73
RUN=$(umask 077 && mktemp -d /private/tmp/tmux-real-input.XXXXXX) || {
	echo "cannot create private tmux runtime directory under /private/tmp" >&2
	exit 73
}
if ! mkdir "$RUN/home"; then
	echo "cannot create private HOME in runtime directory: $RUN" >&2
	exit 73
fi

LOG="$OUTDIR/run.log"
IDENTITY="$OUTDIR/identity.txt"
STATUS="$OUTDIR/status.tsv"
START_MARK="$OUTDIR/started-at"
ORIGINAL_HOME=${HOME:-}
INNER_SOCKET="$RUN/inner.sock"
OUTER_SOCKET="$RUN/outer.sock"
HOME_DIR="$RUN/home"
INNER_SESSION="real-input-inner"
OUTER_SESSION="real-input-outer"
INNER_PID=
INNER_PANE=
INNER_WINDOW=
OUTER_PID=
OUTER_PANE=
CYCLE=0

: > "$START_MARK"

say()
{
	line="$(date '+%F %T') $*"
	printf '%s\n' "$line" >> "$LOG"
	printf '%s\n' "$line" >&2
}

t_inner()
{
	env -u TMUX -u TMUX_PANE HOME="$HOME_DIR" \
	    "$TMUX_BIN" -S "$INNER_SOCKET" -f /dev/null "$@"
}

t_outer()
{
	env -u TMUX -u TMUX_PANE HOME="$HOME_DIR" \
	    "$TMUX_BIN" -S "$OUTER_SOCKET" -f /dev/null "$@"
}

must_inner()
{
	if ! t_inner "$@" >> "$LOG" 2>&1; then
		say "inner command failed: $*"
		exit 1
	fi
}

must_outer()
{
	if ! t_outer "$@" >> "$LOG" 2>&1; then
		say "outer command failed: $*"
		exit 1
	fi
}

inner_identity_ok()
{
	got=$(t_inner display-message -p -t "$INNER_PANE" '#{pid}|#{socket_path}|#{session_name}' 2>/dev/null) || return 1
	[ "$got" = "$INNER_PID|$INNER_SOCKET|$INNER_SESSION" ]
}

outer_identity_ok()
{
	got=$(t_outer display-message -p -t "$OUTER_PANE" '#{pid}|#{socket_path}|#{session_name}' 2>/dev/null) || return 1
	[ "$got" = "$OUTER_PID|$OUTER_SOCKET|$OUTER_SESSION" ]
}

snapshot()
{
	{
		echo "captured=$(date '+%F %T')"
		echo "--- inner identity ---"
		t_inner display-message -p -t "$INNER_PANE" '#{pid}|#{socket_path}|#{session_name}|#{pane_id}|#{window_id}|#{history_size}|#{pane_in_mode}' 2>&1 || :
		echo "--- outer identity ---"
		t_outer display-message -p -t "$OUTER_PANE" '#{pid}|#{socket_path}|#{session_name}|#{pane_id}|#{window_id}' 2>&1 || :
		echo "--- processes ---"
		ps -p "${INNER_PID:-0}","${OUTER_PID:-0}" -o pid=,ppid=,state=,etime=,command= 2>&1 || :
	} >> "$OUTDIR/final-state.txt"
}

collect_evidence()
{
	# The debug build writes focused corruption evidence into its private HOME.
	for name in .tmux-grid-corruption.log .tmux-quarantine.log; do
		if [ -f "$HOME_DIR/$name" ]; then
			cp "$HOME_DIR/$name" "$OUTDIR/$name" 2>> "$LOG" || :
		fi
	done
	# macOS writes a server abort report under the real login home, not tmux's
	# process HOME. Copy only reports created after this run began.
	if [ -n "$ORIGINAL_HOME" ]; then
		for crash_dir in "$ORIGINAL_HOME/Library/Logs/DiagnosticReports" \
		    "$ORIGINAL_HOME/Library/Logs/DiagnosticReports/Retired"; do
			[ -d "$crash_dir" ] || continue
			find "$crash_dir" -type f -name 'tmux-*.ips' -newer "$START_MARK" \
			    -exec cp {} "$OUTDIR/" \; 2>> "$LOG" || :
		done
	fi
}

cleanup()
{
	status=$?
	trap - 0 HUP INT TERM
	snapshot
	collect_evidence
	# Identity checks make this incapable of sending kill-server to a different
	# tmux server, even if this shell inherited the production TMUX variable.
	if [ -n "$INNER_PID" ] && inner_identity_ok; then
		t_inner kill-server >> "$LOG" 2>&1 || :
	fi
	if [ -n "$OUTER_PID" ] && outer_identity_ok; then
		t_outer kill-server >> "$LOG" 2>&1 || :
	fi
	say "finished status=$status output=$OUTDIR"
	exit "$status"
}

trap cleanup 0 HUP INT TERM

wheel_burst()
{
	n=0
	while [ "$n" -lt "$1" ]; do
		# SGR 1006 mouse: button 64 is wheel-up; coordinates are 1-based.
		printf '\033[<64;100;25M'
		n=$((n + 1))
	done
}

history_size()
{
	t_inner display-message -p -t "$INNER_PANE" '#{history_size}' 2>/dev/null || printf '0'
}

server_died()
{
	say "INNER_SERVER_DIED cycle=$CYCLE; preserve $OUTDIR for inspection"
	exit 2
}

say "starting real-input run"
say "binary=$TMUX_BIN profile=$PROFILE history_limit=$HISTORY_LIMIT duration=${DURATION}s output=$OUTDIR"
say "private_runtime=$RUN"
"$TMUX_BIN" -V >> "$LOG" 2>&1
cd "$OUTDIR"

# A private boot session keeps the server alive while all global options are
# installed. tmux copies history-limit into a grid when a pane is created, so
# creating the actual target pane first would lock it to the default 2,000.
BOOT_SESSION="real-input-boot"
BOOT_START=$(env -u TMUX -u TMUX_PANE HOME="$HOME_DIR" TERM=xterm-256color \
	"$TMUX_BIN" -S "$INNER_SOCKET" -f /dev/null new-session -d -P \
	-F '#{pid} #{socket_path}' -s "$BOOT_SESSION" 'exec sleep 600') || {
	say "failed to start isolated inner boot server"
	exit 1
}
set -- $BOOT_START
if [ "$#" -ne 2 ] || [ "$2" != "$INNER_SOCKET" ]; then
	say "inner boot identity was unexpected: $BOOT_START"
	exit 1
fi
INNER_PID=$1

# Minimal reproduction of the relevant production behavior, with no TPM,
# resurrect, plugins, shared hooks, or shared logging. These are installed
# before the target pane exists so its backing grid receives history-limit=20k.
must_inner set-option -g base-index 0
must_inner set-option -g history-limit "$HISTORY_LIMIT"
must_inner set-option -g mouse on
must_inner set-option -g mode-keys vi
must_inner set-option -g escape-time 0
must_inner set-option -g status-position top
must_inner set-option -g focus-events on
must_inner set-option -g allow-passthrough on
must_inner set-hook -g pane-mode-changed 'run-shell -b true'
must_inner set-hook -g after-resize-pane 'run-shell -b true'
must_inner bind-key -T root WheelUpPane if-shell -F '#{||:#{alternate_on},#{pane_in_mode},#{mouse_any_flag}}' 'send-keys -M' 'copy-mode -e'
# There is one active test pane, so select-pane from the production binding is
# immaterial; keeping this as a single command avoids CLI semicolon parsing.
must_inner bind-key -T copy-mode-vi WheelUpPane 'send-keys -X -N 2 scroll-up'
must_inner bind-key -T copy-mode-vi WheelDownPane 'send-keys -X -N 2 scroll-down'

# Start the target only after options are inherited, and discover all targets
# from tmux output rather than assuming window :0 or pane .0.
INNER_START=$(t_inner new-session -d -x "$WIDTH" -y "$HEIGHT" -P \
	-F '#{pane_id} #{window_id} #{pid} #{socket_path}' -s "$INNER_SESSION" \
	"$WORKLOAD 24000 0.05 $PROFILE") || {
	say "failed to create isolated inner target session"
	exit 1
}
set -- $INNER_START
if [ "$#" -ne 4 ] || [ "$3" != "$INNER_PID" ] || [ "$4" != "$INNER_SOCKET" ]; then
	say "inner target identity was unexpected: $INNER_START"
	exit 1
fi
INNER_PANE=$1
INNER_WINDOW=$2
must_inner kill-session -t "$BOOT_SESSION"

{
	echo "runtime=$RUN"
	echo "inner_pid=$INNER_PID"
	echo "inner_socket=$INNER_SOCKET"
	echo "inner_session=$INNER_SESSION"
	echo "inner_pane=$INNER_PANE"
	echo "inner_window=$INNER_WINDOW"
	echo "binary=$TMUX_BIN"
	echo "binary_version=$($TMUX_BIN -V 2>&1)"
	echo "profile=$PROFILE"
	echo "history_limit=$HISTORY_LIMIT"
	echo "--- inner sessions ---"
	t_inner list-sessions
	echo "--- inner panes ---"
	t_inner list-panes -a -F '#{session_name}|#{window_id}|#{pane_id}|#{pane_pid}|#{history_size}'
} > "$IDENTITY" 2>&1
printf '%s\n' 'epoch cycle history_size pane_in_mode inner_pid' > "$STATUS"

# Do not attach the input client until the live pane has enough history for the
# selected allocation/trim profile. clone gives a 600--800KB linedata array;
# trim crosses the 409-line diagnostic boundary while maximizing deletion churn.
warm_deadline=$(($(date +%s) + 120))
while :; do
	if ! inner_identity_ok; then
		server_died
	fi
	history=$(history_size)
	case "$history" in
	''|*[!0-9]*) history=0 ;;
	esac
	if [ "$history" -ge "$MIN_HISTORY" ]; then
		break
	fi
	if [ "$(date +%s)" -ge "$warm_deadline" ]; then
		say "history warmup timed out at $history lines"
		exit 1
	fi
	sleep 1
done
say "history warmed: $history lines"

# The child is a genuine inner tmux client attached to the outer pane's PTY.
# Unsetting TMUX avoids tmux's intentional nested-session refusal.
OUTER_CMD="exec env -u TMUX -u TMUX_PANE HOME=\"$HOME_DIR\" TERM=xterm-256color \"$TMUX_BIN\" -S \"$INNER_SOCKET\" -f /dev/null attach-session -t \"$INNER_SESSION\""
OUTER_START=$(env -u TMUX -u TMUX_PANE HOME="$HOME_DIR" TERM=xterm-256color \
	"$TMUX_BIN" -S "$OUTER_SOCKET" -f /dev/null new-session -d \
	-x "$WIDTH" -y "$HEIGHT" -P \
	-F '#{pane_id} #{pid} #{socket_path}' -s "$OUTER_SESSION" "$OUTER_CMD") || {
	say "failed to start isolated outer server"
	exit 1
}
set -- $OUTER_START
if [ "$#" -ne 3 ] || [ "$3" != "$OUTER_SOCKET" ]; then
	say "outer startup identity was unexpected: $OUTER_START"
	exit 1
fi
OUTER_PANE=$1
OUTER_PID=$2
must_outer set-option -g status off

{
	echo "outer_pid=$OUTER_PID"
	echo "outer_socket=$OUTER_SOCKET"
	echo "outer_session=$OUTER_SESSION"
	echo "outer_pane=$OUTER_PANE"
	echo "--- inner clients ---"
	t_inner list-clients -t "$INNER_SESSION" -F '#{client_tty}|#{client_termname}|#{client_width}x#{client_height}'
} >> "$IDENTITY" 2>&1

client_deadline=$(($(date +%s) + 20))
while :; do
	clients=$(t_inner list-clients -t "$INNER_SESSION" -F '#{client_tty}' 2>/dev/null | awk 'NF { n++ } END { print n + 0 }')
	if [ "$clients" -gt 0 ]; then
		break
	fi
	if [ "$(date +%s)" -ge "$client_deadline" ]; then
		say "inner client never attached through the outer PTY"
		exit 1
	fi
	sleep 1
done

# Prove that the literal terminal packet reaches the real WheelUpPane binding
# before doing a long run. This is the check the older detached harness lacked.
if ! t_outer send-keys -t "$OUTER_PANE" -l "$(wheel_burst 1)" >> "$LOG" 2>&1; then
	say "could not inject preflight wheel packet"
	exit 1
fi
sleep 1
mode=$(t_inner display-message -p -t "$INNER_PANE" '#{pane_in_mode}' 2>/dev/null || :)
if [ "$mode" != 1 ]; then
	say "preflight failed: SGR wheel did not enter copy mode (pane_in_mode=$mode)"
	exit 1
fi
must_outer send-keys -t "$OUTER_PANE" -l q
sleep 1
say "preflight passed: a real SGR wheel event entered copy mode"

BURST=$(wheel_burst "$WHEEL_BURST")
end=$(($(date +%s) + DURATION))
while [ "$(date +%s)" -lt "$end" ]; do
	CYCLE=$((CYCLE + 1))
	if ! inner_identity_ok; then
		server_died
	fi
	# This is the mutation lane recommended upstream: remove grid history, let
	# the busy pane refill it, then expose a fresh clone through real wheel input.
	if [ "$PROFILE" = trim ] && [ $((CYCLE % 3)) -eq 0 ]; then
		must_inner clear-history -t "$INNER_PANE"
		sleep 0.15
	fi
	if ! t_outer send-keys -t "$OUTER_PANE" -l "$BURST" >> "$LOG" 2>&1; then
		if ! inner_identity_ok; then
			server_died
		fi
		say "outer input injection failed while inner server was alive"
		exit 1
	fi
	# Exercise the lifecycle ordering covered by tmux's mode-mutation test while
	# the primary pane is actually in copy mode via a terminal mouse packet.
	if [ "$PROFILE" = mutation ] && [ $((CYCLE % MUTATION_EVERY)) -eq 0 ]; then
		sleep 0.02
		mode=$(t_inner display-message -p -t "$INNER_PANE" '#{pane_in_mode}' 2>/dev/null || :)
		if [ "$mode" != 1 ]; then
			say "mutation expected copy mode, got pane_in_mode=$mode"
			exit 1
		fi
		must_inner rename-window -t "$INNER_WINDOW" "mutation-$CYCLE"
		SIDE_PANE=$(t_inner split-window -d -P -F '#{pane_id}' -t "$INNER_PANE" 'exec cat' 2>> "$LOG") || {
			if ! inner_identity_ok; then server_died; fi
			say "could not create mode-mutation side pane"
			exit 1
		}
		must_inner break-pane -d -s "$SIDE_PANE"
		must_inner join-pane -d -s "$SIDE_PANE" -t "$INNER_PANE"
		must_inner kill-pane -t "$SIDE_PANE"
		TEMP_WINDOW=$(t_inner new-window -d -P -F '#{window_id}' -t "$INNER_SESSION" 'exec sleep 60' 2>> "$LOG") || {
			if ! inner_identity_ok; then server_died; fi
			say "could not create mode-mutation temporary window"
			exit 1
		}
		must_inner kill-window -t "$TEMP_WINDOW"
	fi

	# Change the outer pane's PTY size while copy mode is live. The inner client
	# receives SIGWINCH and tells the inner server to resize/reflow its grid.
	case $((CYCLE % 4)) in
	0) rw=120 rh=30 ;;
	1) rw=220 rh=60 ;;
	2) rw=160 rh=42 ;;
	*) rw=200 rh=50 ;;
	esac
	if [ $((CYCLE % 5)) -eq 0 ]; then
		must_outer resize-window -t "$OUTER_SESSION" -x "$rw" -y "$rh"
	fi

	# Let the input stream be processed before cancelling copy mode for the
	# next root WheelUpPane transition.
	sleep 0.02
	if ! t_outer send-keys -t "$OUTER_PANE" -l q >> "$LOG" 2>&1; then
		if ! inner_identity_ok; then
			server_died
		fi
		say "outer copy-mode cancel failed while inner server was alive"
		exit 1
	fi

	# Free a matched, history-sized screen periodically so allocator reuse races
	# have more opportunities without touching the production server.
	if [ $((CYCLE % CHURN_EVERY)) -eq 0 ]; then
		CHURN_WINDOW=$(t_inner new-window -d -P -F '#{window_id}' \
		    -t "$INNER_SESSION" "$WORKLOAD 24000 0.05 $PROFILE" 2>> "$LOG") || {
			if ! inner_identity_ok; then server_died; fi
			say "could not create allocator-churn window"
			exit 1
		}
		sleep "$CHURN_PAUSE"
		if [ "$PROFILE" = trim ]; then
			must_inner clear-history -t "$CHURN_WINDOW"
		fi
		must_inner kill-window -t "$CHURN_WINDOW"
	fi

	if [ $((CYCLE % 100)) -eq 0 ]; then
		history=$(history_size)
		mode=$(t_inner display-message -p -t "$INNER_PANE" '#{pane_in_mode}' 2>/dev/null || printf '?')
		printf '%s %s %s %s %s\n' "$(date +%s)" "$CYCLE" "$history" "$mode" "$INNER_PID" >> "$STATUS"
		say "cycle=$CYCLE history=$history mode=$mode inner_pid=$INNER_PID"
	fi
done

say "completed cleanly cycles=$CYCLE"
exit 0
