# Timeline

## 2026-06-24 crash

macOS DiagnosticReport observed earlier in the session:

```text
/Users/antonhristov/Library/Logs/DiagnosticReports/tmux-2026-06-24-143330.ips
proc: tmux
pid: 2998
time: 2026-06-24 14:33:29.9179 +0200
exception: EXC_CRASH / SIGABRT
termination: Abort trap: 6
ASI: crashed on child side of fork pre-exec
procPath: /opt/homebrew/*/tmux
coalitionName: com.openssh.sshd.4EE698D5-2C50-484B-8CE9-70FB0ECAE5BD
tmux version at/after investigation: tmux 3.6b
```

Stack:

```text
__pthread_kill
pthread_kill
abort
malloc_vreport
malloc_report
___BUG_IN_CLIENT_OF_LIBMALLOC_POINTER_BEING_FREED_WAS_NOT_ALLOCATED
grid_free_line
grid_clear_lines
screen_reinit
window_copy_clone_screen
window_copy_init
window_pane_set_mode
cmd_copy_mode_exec
cmdq_next
server_loop
proc_loop
server_start
client_main
main
start
```

No copy-mode trigger log existed before this crash. Logging was added afterward.

## 2026-06-24 mitigation/instrumentation

Added tmux copy-mode entry logging:

```text
~/Documents/my-vim-env/bin/tmux-copy-mode-log
~/.tmux-copy-mode.log
```

Relevant commit:

```text
2c2f1dc Log tmux copy-mode entry triggers
```

The logger records session/window/pane/mode/current command/history/client and trigger name before or during copy-mode entry.

## 2026-06-24 repro attempts

Two isolated tmux stress tests were run. Neither reproduced the crash.

See `repro-attempts.md`.

## 2026-06-27 crash

macOS DiagnosticReport currently on disk:

```text
/Users/antonhristov/Library/Logs/DiagnosticReports/tmux-2026-06-27-195150.ips
captureTime: 2026-06-27 19:51:49.9303 +0200
pid: 8240
```

Copy-mode log at the exact crash second:

```text
2026-06-27T19:51:49+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=15642/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
```

There is no matching `hook:copy-mode` for pane `%50` after that line, consistent with tmux dying while initializing copy-mode.

## 2026-06-27 temporary mitigation then revert

Automatic mouse copy-mode entry was briefly blocked:

```text
b811b4b Block automatic mouse copy-mode entry
```

User rejected that because mouse scrollback is required. It was reverted/restored:

```text
11b1b12 Revert "Block automatic mouse copy-mode entry"
b69c20d Restore mouse copy-mode click bindings
```

## 2026-07-06 deep investigation (Claude)

- Disassembled the exact crashing binary (UUID match with the .ips): the abort is
  `free(linedata[py].celldata)` on a grid calloc'd microseconds earlier inside
  `screen_init` (tail call hides the frame). Fresh calloc'd memory contained garbage.
- Mined upstream: #4777/#4790/#4888/#4962/#5159/#5302. 3.6b contains NO fixes;
  3.7+ has two partial ones (`035a2f35`, `2c7f73f9`) that did not stop it.
  nicm added `grid_check_is_clear()` asserts to master (Jun 29-30) testing exactly
  the dirty-fresh-calloc theory, and fixed adjacent stale-pointer bugs (Jul 4-5).
- Built instrumented `next-3.8` (branch `anton-debug`: master + forensic hexdump/
  recycling-ring reporter to `~/.tmux-grid-corruption.log`) and an ASAN build.
- Built `tools/libquarantine.dylib`: freed >=128KB blocks are mprotect(PROT_NONE)
  quarantined; a stale write crashes AT the culprit and stamps `~/.tmux-quarantine.log`.
  Verified against stock 3.6b. Also acts as a mitigation (no dirty recycling).
- Built `tools/calloc-prober` (standalone Apple-bug detector) and
  `tools/stress-copy-mode.sh` (copy-mode churn harness); ran 4h of both
  harnesses (sockets hunt-debug/hunt-stock) + prober (~02:30-06:37).
- 4h results: no repro anywhere — 42,827 instrumented cycles clean, 37,211
  stock+quarantine cycles clean, 29.4TB of calloc verified zero. Conclusion:
  only a long-lived instrumented daily server will catch this.
- Full details: `analysis-2026-07-06.md`.

## 2026-07-06 21:58 crash (classic signature, unarmed)

`tmux-2026-07-06-215849.ips`: the original `grid_free_line` copy-mode abort
again, stock Homebrew 3.6b, before the trap was armed. Machine rebooted at
22:18; launcher was run at 21:59 and 22:23.

## 2026-07-07 17:28 crash (NEW signature, unarmed) + launcher bug

`tmux-2026-07-07-172800.ips` (report landed in `DiagnosticReports/Retired/`):
`__stack_chk_fail` — stack canary smash detected at the epilogue of
`grid_reflow` (offset-verified: `bl __stack_chk_fail` at `tmux+0x30fbc`) —
during `screen_resize_cursor ← window_pane_resize ← layout_fix_panes ←
resize_window`. Same stock 3.6b binary. Consistent with corrupt grid line
data being walked during reflow: same corruption family, resize path instead
of copy-mode path.

The server was supposed to be armed but was not: the old launcher's
`start-server \; set-environment ...` server exited (no sessions), and the
follow-up `new-session -A` started the real server after
`DYLD_INSERT_LIBRARIES` was unset. Confirmed by `.tmux-quarantine.log`
(armed-server constructor + immediate destructor stats at 21:59 and 22:23).
Evidence archived in `incidents/2026-07-07-173412/` (see its `summary.md`).

Fixes/hardening the same day:

- launcher (fixed by ChatGPT) boots via a placeholder session so the armed
  server survives; (added by Claude) verifies with `lsof` that the server
  really has `libquarantine.dylib` loaded and refuses to run unarmed.
- `libquarantine.dylib` logs every fork child (`pthread_atfork`), so the
  long-lived server pid itself appears in `~/.tmux-quarantine.log` as
  arming proof (the server is a fork and never ran the constructor).
- New `tools/sysmon.sh` (auto-started by the launcher): samples memory
  pressure / free+compressor MB / swap / server RSS / sleep-wake into
  `~/.tmux-sysmon.log` every 5 min, to correlate the next incident with
  the suspected real-world triggers.
- Instrumented build's corruption report now records
  `system: pressure/uptime/since_wake` (commit `3625d5a3` on `anton-debug`;
  `install/master-debug` rebuilt; `tools/forensic-grid-report.patch` now
  contains both commits).

## Current state

Mouse scrollback is intentionally enabled despite crash risk.

Logging remains active, so future crashes should keep recording the last copy-mode trigger in:

```text
~/.tmux-copy-mode.log
```

Next crash evidence sources (in addition to the .ips):

```text
~/.tmux-grid-corruption.log   (instrumented build)
~/.tmux-quarantine.log        (quarantined daily server)
~/.calloc-prober.log          (standalone allocator prober)
```

Recommended daily setup: `tools/run-quarantined-tmux.sh` with
`TMUX_BIN=install/master-debug/bin/tmux` (see analysis doc §5).
