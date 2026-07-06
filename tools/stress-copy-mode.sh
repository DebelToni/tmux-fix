#!/bin/sh
# stress-copy-mode.sh — long-running harness for the tmux grid_free_line
# crash (tmux/tmux#5302). Drives copy-mode entry/exit against a pane with
# large history and TUI-like output, with mode-change hooks that fork,
# pane churn and resizes. Run against the instrumented master-debug build
# (grid_check_is_clear + forensic log) or stock tmux + libquarantine.
#
# Usage: stress-copy-mode.sh [tmux-binary] [socket-name] [seconds]
set -u

TMUX_BIN="${1:-$HOME/Documents/tmux-fix/install/master-debug/bin/tmux}"
SOCKET="${2:-crash-hunt}"
DURATION="${3:-14400}"
DIR="$(cd "$(dirname "$0")" && pwd)"
LOG="$HOME/.tmux-stress-$SOCKET.log"
CONF="/tmp/stress-$SOCKET.conf"

say() { echo "$(date '+%F %T') $*" >> "$LOG"; }

cat > "$CONF" <<'EOF'
set -g history-limit 20000
set -g mouse on
set -g escape-time 0
set -g mode-keys vi
set-hook -g pane-mode-changed 'run-shell -b "true"'
set-hook -g after-resize-pane 'run-shell -b "true"'
EOF

# TUI simulator: bursts of SGR-heavy output, cursor motion, unicode,
# OSC8 hyperlinks, occasional alternate-screen flips and clears.
cat > "/tmp/stress-$SOCKET-tui.sh" <<'EOF'
#!/bin/sh
i=0
while :; do
	i=$((i + 1))
	case $((i % 97)) in
	0)	printf '\033[?1049h'; sleep 0.05; printf '\033[?1049l' ;;
	13)	printf '\033[2J\033[H' ;;
	31)	printf '\033]8;;http://example.com/%d\033\\link%d\033]8;;\033\\\n' "$i" "$i" ;;
	esac
	j=0
	while [ $j -lt 40 ]; do
		j=$((j + 1))
		printf '\033[%d;%dH\033[3%dm%d-строка-широчайшая-😀-%d \033[0m' \
		    $((j % 38 + 1)) $((i % 40 + 1)) $((j % 8)) "$i" "$j"
	done
	printf '\n'
	seq $((i % 50 + 20)) | sed "s/^/[$i] output line padding padding padding /"
	sleep 0.2
done
EOF
chmod +x "/tmp/stress-$SOCKET-tui.sh"

T() { "$TMUX_BIN" -L "$SOCKET" "$@"; }

# SIP strips DYLD_* across protected binaries (sh, nohup), so accept the
# interposer path via QUAR_DYLIB and set DYLD_INSERT_LIBRARIES only here,
# where we exec the (unprotected) tmux binary that starts the server.
if [ -n "${QUAR_DYLIB:-}" ]; then
	DYLD_INSERT_LIBRARIES="$QUAR_DYLIB" \
	    "$TMUX_BIN" -L "$SOCKET" -f "$CONF" new-session -d -x 200 -y 50 \
	    -s stress "/tmp/stress-$SOCKET-tui.sh" || exit 1
else
	"$TMUX_BIN" -L "$SOCKET" -f "$CONF" new-session -d -x 200 -y 50 \
	    -s stress "/tmp/stress-$SOCKET-tui.sh" || exit 1
fi
T split-window -d -t stress "seq 1 100000; exec cat /dev/zero | base64 | head -c 100000000 | fold -w 180 | while read l; do echo \"\$l\"; sleep 0.1; done"
say "started: $TMUX_BIN socket=$SOCKET duration=${DURATION}s"

END=$(($(date +%s) + DURATION))
ITER=0
while [ "$(date +%s)" -lt "$END" ]; do
	ITER=$((ITER + 1))
	if ! T has-session -t stress 2>/dev/null; then
		say "SERVER DIED at iter=$ITER — check crash reports," \
		    "~/.tmux-grid-corruption.log, ~/.tmux-quarantine.log"
		exit 2
	fi
	R=$((ITER % 23))
	case "$R" in
	0)	T resize-window -t stress -x $((120 + ITER % 80)) -y $((30 + ITER % 20)) 2>/dev/null ;;
	7)	T respawn-pane -k -t stress.1 "/tmp/stress-$SOCKET-tui.sh" 2>/dev/null ;;
	11)	T split-window -d -t stress 'seq 1 30000; sleep 30' 2>/dev/null ;;
	15)	P=$(T list-panes -t stress -F '#{pane_id}' | tail -1)
		[ "$(T list-panes -t stress | wc -l)" -gt 2 ] && T kill-pane -t "$P" 2>/dev/null ;;
	esac
	# Rare: big linedata free via clear-history (keep history large
	# most of the time so copy-mode clones are >= 600KB).
	[ $((ITER % 401)) -eq 19 ] && T clear-history -t stress.0 2>/dev/null
	# The main event: copy-mode churn on the busy TUI pane.
	T copy-mode -e -t stress.0 2>/dev/null
	T send-keys -t stress.0 -X -N "$((ITER % 30 + 2))" scroll-up 2>/dev/null
	case $((ITER % 5)) in
	0) T send-keys -t stress.0 -X history-top 2>/dev/null ;;
	2) T send-keys -t stress.0 -X page-down 2>/dev/null ;;
	esac
	# -e style exit (scroll to bottom) half the time, cancel otherwise.
	if [ $((ITER % 2)) -eq 0 ]; then
		T send-keys -t stress.0 -X -N 200 scroll-down 2>/dev/null
	fi
	T send-keys -t stress.0 -X cancel 2>/dev/null
	[ $((ITER % 200)) -eq 0 ] && say "iter=$ITER alive"
	sleep 0.3
done
say "finished cleanly after $ITER iterations, no server death"
T kill-server 2>/dev/null
exit 0
