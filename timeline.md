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

## Current state

Mouse scrollback is intentionally enabled despite crash risk.

Logging remains active, so future crashes should keep recording the last copy-mode trigger in:

```text
~/.tmux-copy-mode.log
```
