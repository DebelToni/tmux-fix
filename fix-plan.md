# Fix plan

> **2026-07-06: superseded by `analysis-2026-07-06.md`.** The plan below was
> largely executed: source + binary analysis done, instrumented/ASAN builds made,
> upstream issues rechecked (#4777 etc. are partial-fix-then-persist; #5302 is the
> live one), and stronger tooling than plain ASAN is in place (free-quarantine
> interposer, dirty-calloc prober, forensic grid reporter). Key correction to the
> diagnosis below: `grid_free_line()` is NOT freeing a stale grid pointer of its
> own grid — it frees garbage found inside a freshly calloc'd linedata block,
> i.e. the corruption predates copy-mode entry and lives in allocator-block
> recycling (Apple bug or tmux UAF write). See the analysis doc.

## Current diagnosis

The crash path is tmux copy-mode initialization, triggered by mouse wheel scrollback.

```text
WheelUpPane -> copy-mode -e -> cmd_copy_mode_exec -> window_pane_set_mode -> window_copy_init -> window_copy_clone_screen -> screen_reinit -> grid_clear_lines -> grid_free_line
```

macOS reports:

```text
BUG_IN_CLIENT_OF_LIBMALLOC_POINTER_BEING_FREED_WAS_NOT_ALLOCATED
```

This likely means `grid_free_line()` is freeing a line pointer that is invalid for the current grid ownership model. The invalid pointer may be caused earlier than the crash site.

## What this probably is

- tmux C bug in grid/screen/copy-mode memory ownership.
- macOS ARM/libmalloc catches it aggressively.
- Not likely an Apple Silicon assembly-specific code path.
- Not caused by Pi context size/compaction directly.
- Pi/TUI output may make the grid state more likely to hit the bug.

## Why the crash report alone is insufficient

The Apple crash report shows where the invalid free is detected, not where the pointer became invalid. Patching only `grid_free_line()` blindly could hide the bug, leak memory, or corrupt copy-mode semantics.

## What would be required to fix upstream

1. Build tmux from source with debug symbols and ASAN:

```bash
git clone https://github.com/tmux/tmux.git ~/Documents/tmux-fix/tmux-src
cd ~/Documents/tmux-fix/tmux-src
sh autogen.sh
CFLAGS="-g -O0 -fsanitize=address" LDFLAGS="-fsanitize=address" ./configure --prefix=$HOME/Documents/tmux-fix/install
make -j"$(sysctl -n hw.ncpu)"
make install
```

2. Run a separate debug server/socket, not the production tmux:

```bash
ASAN_OPTIONS=detect_leaks=0:abort_on_error=1:log_path=$HOME/Documents/tmux-fix/asan   ~/Documents/tmux-fix/install/bin/tmux -L debug -f ~/.tmux.conf new -s debug
```

3. Reproduce with real mouse scrollback on Pi/TUI panes.

4. If ASAN catches it, inspect the allocation/free stack. The target functions to instrument/review are:

```text
grid_free_line
grid_clear_lines
grid_duplicate_lines
screen_reinit
window_copy_clone_screen
window_copy_init
cmd_copy_mode_exec
```

5. Patch tmux, then stress test:

```text
copy-mode entry/exit
mouse wheel scrollback
active output while entering copy-mode
pane/window resize while copy-mode opens
history near limit
wide/unicode output
```

6. Submit upstream issue/PR with:

```text
macOS version
arch
tmux version/commit
exact crash stack
ASAN trace
minimal-ish repro if found
patch rationale
```

## Upstream references/leads

Earlier search found tmux upstream issues with similar macOS/copy-mode/grid crash signatures:

```text
tmux/tmux#4777
tmux/tmux#4962
tmux/tmux#4888
```

These should be rechecked against a fresh ASAN trace before filing/patching.

## Why people may not have fixed it yet

- Intermittent.
- Needs macOS/ARM/libmalloc behavior.
- May require real terminal mouse-event timing.
- Crash stack identifies the free site, not the corruption origin.
- tmux maintainership bandwidth is limited.

## Why an AI agent can help

An AI agent can automate source builds, instrumentation, stress harnesses, ASAN analysis, and patch iteration. It still needs a reproducible or ASAN-captured failure to avoid guessing inside tmux grid memory management.
