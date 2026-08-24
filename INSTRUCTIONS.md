# tmux crash hunt — final report & operating instructions

Written 2026-07-06 after the deep investigation session. Self-contained:
readable later or on another machine without any Claude session context.
Full technical detail lives in `analysis-2026-07-06.md`; this file is the
"what happened and what do I do" version.

## 1. What the investigation found

- The crash (`grid_free_line` → `POINTER_BEING_FREED_WAS_NOT_ALLOCATED`
  when mouse wheel enters copy-mode) is **not a bug at the crash site**.
  Disassembly of the exact crashing Homebrew 3.6b binary (UUID-matched to
  the macOS crash report) proves tmux was clearing a grid it had
  calloc'd microseconds earlier — memory that must be all-zero but
  contained stale `grid_line` structs with already-freed pointers.
- Cause: a freed ~600–800KB copy-mode grid block gets **recycled by the
  macOS 26 allocator without effective zeroing** — either an Apple
  allocator issue or a tmux use-after-free write that dirties a cached
  block. Only manifests on macOS 26.x / Apple Silicon.
- This is upstream issue **tmux/tmux#5302** (open), the successor of
  #4777/#4962/#5159. Installed tmux 3.6b has **zero** fixes; 3.7b has two
  partial ones that did not stop it. The maintainer (nicm) added
  `grid_check_is_clear()` asserts to master on Jun 29–30 2026 hunting
  exactly this, and asks affected users to run a master debug build.
- 4h of aggressive synthetic reproduction (three parallel experiments,
  ~80k copy-mode cycles, 29.4TB of verified callocs) produced **no
  repro** — the bug needs real-world conditions (days of uptime,
  sleep/wake, memory pressure). So the trap must be the daily server.

## 2. What is installed on this machine

| Thing | Where |
|---|---|
| Instrumented tmux (`next-3.8` = master + nicm's checks + forensic corruption reporter) | `install/master-debug/bin/tmux` |
| Same but ASAN build (for stress runs only, slower) | `install/master-asan/bin/tmux` |
| Source for both (patch = branch `anton-debug`, commit `e9e979fd`) | `tmux-src/` (worktree `tmux-src-asan/`) |
| Free-quarantine interposer (catches stale writes at the culprit; also a mitigation) | `tools/libquarantine.dylib` (source `tools/quarantine.c`) |
| Daily-server launcher (verifies arming, starts sysmon) | `tools/run-quarantined-tmux.sh` |
| System-context sampler (pressure/swap/sleep-wake → `~/.tmux-sysmon.log`) | `tools/sysmon.sh` |
| Standalone allocator prober | `tools/calloc-prober` |
| Copy-mode stress harness | `tools/stress-copy-mode.sh` |

## 3. Daily usage (the trap)

When convenient (this kills current sessions; tmux-resurrect restores):

```sh
tmux kill-server
TMUX_BIN=$HOME/Documents/tmux-fix/install/master-debug/bin/tmux \
    ~/Documents/tmux-fix/tools/run-quarantined-tmux.sh
```

- The launcher prints `armed: server pid NNN, binary ...` on success. Since
  2026-07-07 it *verifies* (via `lsof`) that the server process really has
  `libquarantine.dylib` loaded and refuses to continue otherwise — an
  earlier launcher bug silently started an unarmed server and a crash's
  evidence was lost (see `incidents/2026-07-07-173412/summary.md`).
- It also auto-starts `tools/sysmon.sh`, which samples memory pressure,
  swap, server RSS and sleep/wake into `~/.tmux-sysmon.log` every 5 min
  and exits by itself when the server dies.
- Mouse scrollback stays fully enabled — no config compromise.
- The quarantine makes dirty-block recycling impossible, so the crash
  most likely **stops happening** while armed; if something still writes
  into freed memory, the server crashes **at the culprit** instead.
- Overhead: up to 256MB of parked freed memory, negligible CPU.
- Fallback without instrumentation: plain `run-quarantined-tmux.sh`
  uses stock Homebrew tmux (consider `brew upgrade tmux` → 3.7b first).

## 4. When something crashes / aborts — collect BEFORE restarting

```sh
mkdir -p ~/Documents/tmux-fix/incidents/$(date +%F-%H%M)
cd ~/Documents/tmux-fix/incidents/$(date +%F-%H%M)
cp ~/Library/Logs/DiagnosticReports/tmux-*.ips . 2>/dev/null
cp ~/Library/Logs/DiagnosticReports/Retired/tmux-*.ips . 2>/dev/null
cp ~/.tmux-grid-corruption.log . 2>/dev/null   # forensic hexdump report
cp ~/.tmux-quarantine.log .     2>/dev/null    # look for "CAUGHT stale access"
cp ~/.tmux-copy-mode.log .      2>/dev/null    # last copy-mode trigger
cp ~/.tmux-sysmon.log .         2>/dev/null    # system state before the crash
```

How to read the evidence (details in `analysis-2026-07-06.md` §3):

- `.tmux-grid-corruption.log` exists → the dirty-calloc assert fired; the
  hexdump + "MATCH ... recycled" lines show whose memory it was.
- `CAUGHT stale access` in the quarantine log → tmux UAF writer found;
  the matching `.ips` stack IS the bug — fixable, report upstream.
- Only a plain `.ips` with an assert in `grid_check_is_clear` at
  `grid_create` → calloc returned dirty memory → Apple-side evidence.
- Then: post to https://github.com/tmux/tmux/issues/5302 (draft comment
  ready in `analysis-2026-07-06.md` §6) and/or file an Apple Feedback.

## 5. Resuming the investigation with Claude

Yes — just start a Claude Code session **in this folder**
(`~/Documents/tmux-fix`) and say something like *"a crash happened while
running the quarantined tmux, inspect the incident"*. Persistent memory
for this folder plus these docs carry the full context; pointing at the
`incidents/<date>/` folder is enough. On a different machine, clone/copy
this folder — everything needed to re-derive state is in the markdown
files; binaries/source can be rebuilt (see §6).

## 6. Rebuilding on another machine

```sh
git clone https://github.com/tmux/tmux.git tmux-src && cd tmux-src
git checkout master
git am ../tools/forensic-grid-report.patch   # 2 commits: e9e979fd + 3625d5a3
sh autogen.sh
./configure --prefix=$HOME/Documents/tmux-fix/install/master-debug \
    --enable-debug --disable-optimizations --enable-utf8proc --enable-sixel
make -j"$(sysctl -n hw.ncpu)" && make install
cc -O2 -Wall -dynamiclib -o tools/libquarantine.dylib tools/quarantine.c
cc -O2 -Wall -o tools/calloc-prober tools/calloc-prober.c
```

(Needs Homebrew: `automake autoconf pkg-config libevent utf8proc`.)

## 7. Watch upstream

- https://github.com/tmux/tmux/issues/5302 — the live issue; if nicm
  lands a real fix on master, rebuild `master-debug` from new HEAD
  (re-apply the forensic patch with `git rebase` of `anton-debug`).
- Relevant recent master commits: `ad74c5ed`, `928c7a97` (checks),
  `eda7e563` (calloc), `7a8f8f5a` (stale mode pointers), `3f065cf7`
  (pane refcount).
