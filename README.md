# tmux copy-mode crash investigation

This folder collects everything currently known about Anton's tmux crashes.

Files:

- `timeline.md` — chronological crash/instrumentation/mitigation notes.
- `environment.md` — machine/tmux/config snapshot.
- `crash-reports.md` — parsed macOS DiagnosticReports for tmux crashes.
- `copy-mode-log.md` — trigger log from `~/.tmux-copy-mode.log`, including the 2026-06-27 crash second.
- `repro-attempts.md` — isolated stress tests already tried.
- `fix-plan.md` — likely root cause, why this is hard, and a concrete debug/upstream plan.

Current strongest conclusion:

```text
The 2026-06-27 crash was triggered by WheelUpPane entering tmux copy-mode on the Code-JEPA Pi pane. tmux died in grid_free_line during copy-mode initialization.
```

Crash signature:

```text
BUG_IN_CLIENT_OF_LIBMALLOC_POINTER_BEING_FREED_WAS_NOT_ALLOCATED
grid_free_line
grid_clear_lines
screen_reinit
window_copy_clone_screen
window_copy_init
window_pane_set_mode
cmd_copy_mode_exec
```

Current user preference:

```text
Keep mouse scrollback enabled despite crash risk.
```
