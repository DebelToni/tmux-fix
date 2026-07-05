# Crash reports

## tmux-2026-06-24-143330.ips

This file was observed earlier in the session but is no longer present in `~/Library/Logs/DiagnosticReports` at the time this folder was generated.

- Path: `/Users/antonhristov/Library/Logs/DiagnosticReports/tmux-2026-06-24-143330.ips`
- procName: `tmux`
- pid: `2998`
- captureTime: `2026-06-24 14:33:29.9179 +0200`
- procPath: `/opt/homebrew/*/tmux`
- coalitionName: `com.openssh.sshd.4EE698D5-2C50-484B-8CE9-70FB0ECAE5BD`
- faultingThread: `0`
- exception: `EXC_CRASH / SIGABRT`
- termination: `Abort trap: 6`
- ASI: `{'libsystem_c.dylib': ['crashed on child side of fork pre-exec']}`

Crashed stack:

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

## tmux-2026-06-27-195150.ips

- Path: `/Users/antonhristov/Library/Logs/DiagnosticReports/tmux-2026-06-27-195150.ips`
- File mtime: 2026-06-27T19:51:50+02:00
- procName: `tmux`
- pid: `8240`
- captureTime: `2026-06-27 19:51:49.9303 +0200`
- procPath: `/opt/homebrew/*/tmux`
- coalitionName: `com.openssh.sshd.792E8D88-838C-4238-94E4-C79364FBB448`
- faultingThread: `0`
- exception: `{'codes': '0x0000000000000000, 0x0000000000000000', 'rawCodes': [0, 0], 'type': 'EXC_CRASH', 'signal': 'SIGABRT'}`
- termination: `{'flags': 0, 'code': 6, 'namespace': 'SIGNAL', 'indicator': 'Abort trap: 6', 'byProc': 'tmux', 'byPid': 8240}`
- ASI: `{'libsystem_c.dylib': ['crashed on child side of fork pre-exec']}`

Used images of interest:

```json
[
  {
    "source": "P",
    "arch": "arm64",
    "base": 4368531456,
    "size": 688128,
    "uuid": "d84068c8-8afc-3654-b30f-a2248617a026",
    "path": "/opt/homebrew/*/tmux",
    "name": "tmux"
  },
  {
    "source": "P",
    "arch": "arm64e",
    "base": 6619267072,
    "size": 328152,
    "uuid": "5fae4807-4d2b-3a95-a63a-dd96d3da11b4",
    "path": "/usr/lib/system/libsystem_malloc.dylib",
    "name": "libsystem_malloc.dylib"
  }
]
```

Crashed stack:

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

