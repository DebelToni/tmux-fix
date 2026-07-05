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
