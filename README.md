# tmux copy-mode crash investigation

This folder collects everything currently known about Anton's tmux crashes.

> **Start here: `INSTRUCTIONS.md`** — final report, daily setup, and the
> exact checklist for when the next crash happens (works standalone on
> any machine). Technical deep-dive: `analysis-2026-07-06.md`.

Files:

- `timeline.md` — chronological crash/instrumentation/mitigation notes.
- `environment.md` — machine/tmux/config snapshot.
- `crash-reports.md` — parsed macOS DiagnosticReports for tmux crashes.
- `copy-mode-log.md` — trigger log from `~/.tmux-copy-mode.log`, including the 2026-06-27 crash second.
- `repro-attempts.md` — isolated stress tests already tried.
- `fix-plan.md` — likely root cause, why this is hard, and a concrete debug/upstream plan.
- `analysis-2026-07-06.md` — **read this first**: binary-level root-cause analysis, upstream state, tools built, next steps.
- `tools/` — quarantine interposer, calloc prober, stress harness, production launcher.
- `tmux-src/` — tmux git clone; branch `anton-debug` = master + forensic corruption reporter.
- `install/master-debug/`, `install/master-asan/` — instrumented builds (`tmux next-3.8`).

Current strongest conclusion:

```text
The crash site is innocent: tmux aborts freeing garbage found in a linedata block it calloc'd
microseconds earlier (proven by offset-level disassembly of the exact crashing binary).
A freed ~600-800KB copy-mode clone grid gets recycled without effective zeroing — either a
macOS 26 allocator bug or a tmux use-after-free write that breaks the allocator's cleanliness
assumption. Upstream is hunting exactly this (tmux/tmux#5302, grid_check_is_clear on master).
tmux 3.6b lacks ALL partial fixes; instrumented next-3.8 builds + a free-quarantine
interposer are in place to catch the culprit. See analysis-2026-07-06.md.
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

Second signature seen 2026-07-07 (same corruption, resize path — see
`incidents/2026-07-07-173412/summary.md`):

```text
__stack_chk_fail            (stack canary smash at grid_reflow epilogue)
grid_reflow
screen_resize_cursor
window_pane_resize
layout_fix_panes
resize_window
```

Current user preference:

```text
Keep mouse scrollback enabled despite crash risk.
```
