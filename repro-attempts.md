# Reproduction attempts

## Isolated stress run 1

Command created an isolated tmux server with `tmux -L pi-crash-test-* -f /dev/null`, filled pane history with about 90k lines, then repeatedly entered/exited copy-mode and scrolled/search/resized.

Operations included:

```text
copy-mode
send-keys -X history-top
send-keys -X page-down
send-keys -X halfpage-down
send-keys -X page-up
resize-pane
send-keys -X refresh-from-pane
quit copy-mode
```

Result:

```text
iter 100 ... iter 1200
completed without crash
latest crash report unchanged
```

## Isolated stress run 2 with real config

Command created an isolated tmux server with `tmux -L pi-crash-realconf-* -f ~/.tmux.conf`, filled pane history with about 160k lines including unicode/wide characters, then repeatedly exercised multiple copy-mode entry modes.

Operations included:

```text
copy-mode -e
copy-mode -u
copy-mode -H
copy-mode -M
copy-mode
send-keys -X history-top
send-keys -X search-forward "pi"
send-keys -X next-matching-bracket
send-keys -X page-down/page-up/halfpage-down
resize-window
refresh-from-pane
quit copy-mode
```

Result:

```text
iter 150 ... iter 1800
completed without crash
latest crash report unchanged
```

## Interpretation

The crash is intermittent. Long history plus copy-mode alone was not sufficient to reproduce. The missing ingredient may be real client mouse input timing, live Pi/TUI redraw behavior, resizing while output is active, or a specific grid state in the active pane.

## 2026-07-06 targeted runs (see analysis-2026-07-06.md)

Understanding update: the trigger is not copy-mode mechanics but allocator
recycling of freed ~600-800KB linedata blocks, so the harness now maximizes
free/calloc cycles of big grids plus forking hooks, pane destruction, resizes
and TUI-style output. Started (4h each, ~02:26):

```text
tools/stress-copy-mode.sh install/master-debug/bin/tmux hunt-debug 14400
DYLD_INSERT_LIBRARIES=tools/libquarantine.dylib tools/stress-copy-mode.sh /opt/homebrew/bin/tmux hunt-stock 14400
tools/calloc-prober 14400   (~2 GB/s of verified-zero calloc, tmux-like pattern)
```

Results (all completed 2026-07-06 ~06:37, 4h each):

```text
master-debug harness: 42,827 copy-mode cycles — no crash, no corruption detected
stock 3.6b + quarantine harness: 37,211 cycles — no crash, no stale write caught
calloc-prober: 42M iterations, 29.4TB of calloc verified zero — no dirty calloc
```

Even "no repro" is informative: a readily-reproducible allocator bug is ruled
out, and hours of synthetic copy-mode churn cannot plant the poison. The real
daily workload (days of uptime, memory pressure, sleep/wake, real Ghostty/Pi
interaction) remains the only known trigger, which is why the daily server
should run instrumented (analysis doc §5).
