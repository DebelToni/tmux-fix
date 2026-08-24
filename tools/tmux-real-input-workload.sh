#!/bin/sh
# Normal-screen workload for the real terminal-input reproducer.
set -u

SEED_LINES="${1:-24000}"
DELAY="${2:-0.05}"
PROFILE="${3:-clone}"

case "$PROFILE" in
clone|trim|mutation) ;;
*)
	echo "unknown workload profile: $PROFILE" >&2
	exit 64
	;;
esac

# awk writes the initial history far faster than one shell printf per line.
awk -v count="$SEED_LINES" 'BEGIN {
	for (i = 1; i <= count; i++)
		printf "[seed %05d] wide: grid clone padding 0123456789\n", i
}'

i=0
while :; do
	i=$((i + 1))
	if [ "$PROFILE" = trim ]; then
		# The upstream hypothesis is a stale grid pointer while lines are
		# cleared/dropped. This makes terminal clears and history trimming common.
		if [ $((i % 17)) -eq 0 ]; then
			printf '\033[H\033[2J'
		fi
		awk -v base="$i" 'BEGIN {
			for (j = 1; j <= 128; j++)
				printf "[trim %08d/%03d] grid clear/history pressure 0123456789\n", base, j
		}'
	elif [ "$PROFILE" = mutation ]; then
		# Keep the large source grid full while the harness repeatedly rebuilds
		# sibling/window topology around a copy-mode host pane.
		awk -v base="$i" 'BEGIN {
			for (j = 1; j <= 128; j++)
				printf "[mutation %08d/%03d] mode lifetime grid pressure 0123456789\n", base, j
		}'
	else
		printf '\033[%d;%dH\033[3%dm[live %08d] cafe grid/reflow padding\033[0m\n' $((i % 45 + 1)) $((i % 180 + 1)) $((i % 8)) "$i"
		printf '\033]8;;https://example.invalid/tmux/%d\033\\link-%d\033]8;;\033\\ live tail %08d\n' "$i" "$i" "$i"
	fi
	sleep "$DELAY"
done
