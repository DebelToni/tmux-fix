# Isolated tmux reproduction results — 2026-07-09

## Result

There is now a **reproducible tmux 3.6b crash** that never contacts the
attached/default tmux server.

| Binary | Exact upstream mode-mutation regression | Result |
| --- | --- | --- |
| `/opt/homebrew/bin/tmux` (`tmux 3.6b`) | 3 runs | **3/3 SIGSEGV** |
| `install/master-debug/bin/tmux` (`tmux next-3.8`) | 2 runs | **2/2 pass** |

The stock crash has the same stack on every run:

```text
window_tree_build
mode_tree_build
mode_tree_resize
layout_fix_panes
cmd_join_pane_exec
```

It is a null-pointer `SIGSEGV` in tree mode while `join-pane` changes the
layout. It is **not yet proven to be the same defect** as the production
mouse/copy-mode `grid_free_line` abort. It is, however, a genuine,
deterministic old-3.6b server crash and validates the isolated crash-hunting
setup.

The matching master fix is
[`7a8f8f5a` — "Do not use stale pointers in modes"]
(https://github.com/tmux/tmux/commit/7a8f8f5a74527517dcd8777cac916caf798aa5c8).
It adds null checks around the `wl->window->active` dereferences used by tree
mode, exactly where the stock reports land.

## Repeat it safely

```sh
# Expected to crash stock 3.6b, with an .ips copied into the output directory.
tools/run-mode-mutation-regress.sh /opt/homebrew/bin/tmux \
  incidents/mode-mutation-stock-$(date +%Y%m%d-%H%M%S)

# Expected to pass on the local instrumented master build.
tools/run-mode-mutation-regress.sh install/master-debug/bin/tmux \
  incidents/mode-mutation-master-$(date +%Y%m%d-%H%M%S)
```

The runner creates a fresh `TMUX_TMPDIR` and private `HOME`, removes inherited
`TMUX`/`TMUX_PANE`, and runs the upstream `regress/mode-mutation.sh` script.
Its `test` and `test2` servers cannot be the normal `default` socket. It only
ever kills those private labels.

## Preserved evidence

- First hit: `incidents/2026-07-09-234323-mode-mutation/`
- Stock repeats: `incidents/2026-07-09-mode-mutation-repeat-1/` and
  `incidents/2026-07-09-mode-mutation-repeat-2/`
- Passing master-debug controls: `incidents/2026-07-09-mode-mutation-master-debug/`
  and `incidents/2026-07-09-mode-mutation-master-debug-repeat/`

Each failed run includes the original macOS `.ips`, its private runtime path,
the exact binary/version, and captured regression output.

## Natural crash-hunt lanes tried

`tools/stress-real-input.sh` provides three isolated real-client profiles:

- `clone`: 20k-history copy-mode clones plus real SGR wheel and PTY resize.
- `trim`: a 512-line history with terminal clears, `clear-history`, short-lived
  panes, and real wheel-triggered copy-mode.
- `mutation`: copy mode plus split/break/join/kill/window lifecycle changes.

All use an outer tmux pane as a real PTY client; an SGR wheel preflight must
actually enter copy mode before the run proceeds. The bounded runs on 2026-07-09
were clean:

| Run | Cycles | Result |
| --- | ---: | --- |
| stock `trim` | 2,535 | clean |
| master-debug `trim` | 2,547 | clean, no corruption report |
| stock `clone` | 5,274 | clean |
| stock `mutation` | 4,263 | clean |
| stock `mutation` with continuous large-grid refill | 4,362 | clean |

Those clean runs do not clear the original mouse/copy-mode investigation: its
upstream reports remain [#4962](https://github.com/tmux/tmux/issues/4962) and
[#5302](https://github.com/tmux/tmux/issues/5302). They establish that the
synthetic workload is really driving input, reflow, history clearing, and
topology mutation, while the reproduced tree-mode crash is a separate fixed
3.6b defect.
