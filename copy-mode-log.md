# Copy-mode trigger log

Source: `/Users/antonhristov/.tmux-copy-mode.log`

## Important observations

- Logging was added after the 2026-06-24 crash, so that crash has no trigger-log evidence.
- The 2026-06-27 crash has a trigger at the exact crash second: `WheelUpPane` on the `Code-JEPA` Pi pane.
- For the crashing pane, no later `hook:copy-mode` entry appears before the crash, consistent with dying during copy-mode initialization.

## 2026-06-27 crash

```text
2026-06-27T19:51:49+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=15642/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:51:50+0200 trigger=WheelUpPane session=AI window=1:zsh pane=%0 mode= cmd=zsh pid=90513 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:51:50+0200 trigger=hook:copy-mode session=AI window=1:zsh pane=%0 mode=copy-mode cmd=zsh pid=90513 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:51:51+0200 trigger=hook: session=AI window=1:[tmux] pane=%0 mode= cmd=zsh pid=90513 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
```

## 2026-06-24 post-logging only

```text
2026-06-24T14:44:44+0200 trigger=manual-test session=AI window=1:SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=1188/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:45:43+0200 trigger=WheelUpPane session=AI window=1:SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=1310/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:45:43+0200 trigger=hook:copy-mode session=AI window=1:SUPER-GIANT pane=%2 mode=copy-mode cmd=node pid=72045 alt=0 mouse=0 history=1310/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:45:56+0200 trigger=hook: session=AI window=1:SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=1322/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:08+0200 trigger=WheelUpPane session=AI window=1:✓ SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=206/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:08+0200 trigger=hook:copy-mode session=AI window=1:✓ SUPER-GIANT pane=%2 mode=copy-mode cmd=node pid=72045 alt=0 mouse=0 history=206/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:13+0200 trigger=hook: session=AI window=1:✓ SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=206/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:49+0200 trigger=WheelUpPane session=AI window=3:✓ antonhristov pane=%6 mode= cmd=node pid=81407 alt=0 mouse=0 history=40/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:49+0200 trigger=hook:copy-mode session=AI window=3:✓ antonhristov pane=%6 mode=copy-mode cmd=node pid=81407 alt=0 mouse=0 history=40/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:53:51+0200 trigger=WheelUpPane session=AI window=2:antonhristov pane=%3 mode= cmd=node pid=3611 alt=0 mouse=0 history=9171/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:53:51+0200 trigger=hook:copy-mode session=AI window=2:antonhristov pane=%3 mode=copy-mode cmd=node pid=3611 alt=0 mouse=0 history=9171/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:53:54+0200 trigger=hook: session=AI window=2:antonhristov pane=%3 mode= cmd=node pid=3611 alt=0 mouse=0 history=9171/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:54:35+0200 trigger=WheelUpPane session=AI window=3:antonhristov pane=%5 mode= cmd=node pid=5457 alt=0 mouse=0 history=65/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:54:35+0200 trigger=hook:copy-mode session=AI window=3:antonhristov pane=%5 mode=copy-mode cmd=node pid=5457 alt=0 mouse=0 history=65/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:54:38+0200 trigger=hook: session=AI window=3:antonhristov pane=%5 mode= cmd=node pid=5457 alt=0 mouse=0 history=65/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
```

## Tail at capture time

```text
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:09+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:58:51+0200 trigger=WheelUpPane session=AI window=4:node pane=%8 mode= cmd=node pid=98358 alt=0 mouse=0 history=215/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:58:51+0200 trigger=hook:copy-mode session=AI window=4:[tmux] pane=%8 mode=copy-mode cmd=node pid=98358 alt=0 mouse=0 history=215/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:58:55+0200 trigger=hook: session=AI window=4:node pane=%8 mode= cmd=node pid=98358 alt=0 mouse=0 history=215/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:59:01+0200 trigger=WheelUpPane session=AI window=4:node pane=%8 mode= cmd=node pid=98358 alt=0 mouse=0 history=5190/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:59:01+0200 trigger=hook:copy-mode session=AI window=4:node pane=%8 mode=copy-mode cmd=node pid=98358 alt=0 mouse=0 history=5190/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:59:34+0200 trigger=hook: session=AI window=3:node pane=%7 mode= cmd=node pid=97824 alt=0 mouse=0 history=6/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:00:17+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3987/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:00:17+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=91772 alt=0 mouse=0 history=3987/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:00:57+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3987/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:01:42+0200 trigger=WheelUpPane session=AI window=3:node pane=%9 mode= cmd=node pid=99275 alt=0 mouse=0 history=1328/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:01:42+0200 trigger=hook:copy-mode session=AI window=3:[tmux] pane=%9 mode=copy-mode cmd=node pid=99275 alt=0 mouse=0 history=1328/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:02:03+0200 trigger=hook: session=AI window=3:node pane=%9 mode= cmd=node pid=99275 alt=0 mouse=0 history=1328/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:02:55+0200 trigger=WheelUpPane session=AI window=2:node pane=%7 mode= cmd=node pid=97824 alt=0 mouse=0 history=2773/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:02:55+0200 trigger=hook:copy-mode session=AI window=2:[tmux] pane=%7 mode=copy-mode cmd=node pid=97824 alt=0 mouse=0 history=2773/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
```

## Full log snapshot

```text
Wed Jun 24 14:44:12 CEST 2026 trigger=test session=AI window=1:✓ SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=1186/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:44:44+0200 trigger=manual-test session=AI window=1:SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=1188/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:45:43+0200 trigger=WheelUpPane session=AI window=1:SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=1310/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:45:43+0200 trigger=hook:copy-mode session=AI window=1:SUPER-GIANT pane=%2 mode=copy-mode cmd=node pid=72045 alt=0 mouse=0 history=1310/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:45:56+0200 trigger=hook: session=AI window=1:SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=1322/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:08+0200 trigger=WheelUpPane session=AI window=1:✓ SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=206/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:08+0200 trigger=hook:copy-mode session=AI window=1:✓ SUPER-GIANT pane=%2 mode=copy-mode cmd=node pid=72045 alt=0 mouse=0 history=206/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:13+0200 trigger=hook: session=AI window=1:✓ SUPER-GIANT pane=%2 mode= cmd=node pid=72045 alt=0 mouse=0 history=206/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:49+0200 trigger=WheelUpPane session=AI window=3:✓ antonhristov pane=%6 mode= cmd=node pid=81407 alt=0 mouse=0 history=40/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:48:49+0200 trigger=hook:copy-mode session=AI window=3:✓ antonhristov pane=%6 mode=copy-mode cmd=node pid=81407 alt=0 mouse=0 history=40/20000 client=/dev/ttys004 tty=/dev/ttys004 key_table=root
2026-06-24T14:53:51+0200 trigger=WheelUpPane session=AI window=2:antonhristov pane=%3 mode= cmd=node pid=3611 alt=0 mouse=0 history=9171/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:53:51+0200 trigger=hook:copy-mode session=AI window=2:antonhristov pane=%3 mode=copy-mode cmd=node pid=3611 alt=0 mouse=0 history=9171/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:53:54+0200 trigger=hook: session=AI window=2:antonhristov pane=%3 mode= cmd=node pid=3611 alt=0 mouse=0 history=9171/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:54:35+0200 trigger=WheelUpPane session=AI window=3:antonhristov pane=%5 mode= cmd=node pid=5457 alt=0 mouse=0 history=65/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:54:35+0200 trigger=hook:copy-mode session=AI window=3:antonhristov pane=%5 mode=copy-mode cmd=node pid=5457 alt=0 mouse=0 history=65/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T14:54:38+0200 trigger=hook: session=AI window=3:antonhristov pane=%5 mode= cmd=node pid=5457 alt=0 mouse=0 history=65/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:00:06+0200 trigger=WheelUpPane session=AI window=3:✓ antonhristov pane=%5 mode= cmd=node pid=5457 alt=0 mouse=0 history=152/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:00:06+0200 trigger=hook:copy-mode session=AI window=3:✓ antonhristov pane=%5 mode=copy-mode cmd=node pid=5457 alt=0 mouse=0 history=152/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:00:21+0200 trigger=hook: session=AI window=3:✓ antonhristov pane=%5 mode= cmd=node pid=5457 alt=0 mouse=0 history=152/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:01:23+0200 trigger=WheelUpPane session=AI window=1:antonhristov pane=%3 mode= cmd=node pid=3611 alt=0 mouse=0 history=548/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:01:23+0200 trigger=hook:copy-mode session=AI window=1:antonhristov pane=%3 mode=copy-mode cmd=node pid=3611 alt=0 mouse=0 history=548/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:01:24+0200 trigger=hook: session=AI window=1:antonhristov pane=%3 mode= cmd=node pid=3611 alt=0 mouse=0 history=548/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:03:44+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=1834/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:03:44+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=1834/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:03:58+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=1834/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:18:39+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=3647/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:18:39+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=3647/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:18:55+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=3677/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:30:00+0200 trigger=WheelUpPane session=AI window=2:zsh pane=%11 mode= cmd=zsh pid=18224 alt=0 mouse=0 history=204/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:30:00+0200 trigger=hook:copy-mode session=AI window=2:[tmux] pane=%11 mode=copy-mode cmd=zsh pid=18224 alt=0 mouse=0 history=204/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:30:01+0200 trigger=hook: session=AI window=2:zsh pane=%11 mode= cmd=zsh pid=18224 alt=0 mouse=0 history=204/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:30:02+0200 trigger=WheelUpPane session=AI window=2:zsh pane=%11 mode= cmd=zsh pid=18224 alt=0 mouse=0 history=204/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:30:02+0200 trigger=hook:copy-mode session=AI window=2:[tmux] pane=%11 mode=copy-mode cmd=zsh pid=18224 alt=0 mouse=0 history=204/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:30:22+0200 trigger=hook: session=AI window=2:zsh pane=%11 mode= cmd=zsh pid=18224 alt=0 mouse=0 history=204/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:54:22+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=4892/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:54:22+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=4892/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T15:55:23+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=4892/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T16:58:49+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7994/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T16:58:49+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=7994/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T16:58:58+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7994/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T17:51:49+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6225/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T17:51:49+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=6225/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T17:59:13+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6225/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T17:59:43+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6225/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T17:59:43+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=6225/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T17:59:49+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=5783/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:01:43+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6167/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:01:43+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=6167/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:06:54+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6167/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:07:02+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6167/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:07:02+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=6167/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:07:12+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6167/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:13:53+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:13:53+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=6686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:14:06+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:22:42+0200 trigger=hook:tree-mode session=servers window=1:✓ jarvis pane=%4 mode=tree-mode cmd=zsh pid=3662 alt=0 mouse=0 history=4/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-24T18:22:42+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%24 mode= cmd=Python pid=46209 alt=0 mouse=0 history=0/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-24T18:25:43+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6976/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:25:43+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=6976/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:25:51+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=6992/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:25:55+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7011/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:25:55+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=7011/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:26:01+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=3703/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:27:54+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7305/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:27:54+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=7305/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:28:01+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7305/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:41:05+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7823/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:41:05+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=7823/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:41:23+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7823/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:43:48+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7904/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:43:48+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=7904/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:45:24+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7904/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:47:50+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7983/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:47:50+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=7983/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:47:58+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=7983/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:49:00+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=8033/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:49:00+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=8033/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:49:09+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=8033/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:50:02+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=8134/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:50:02+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=8134/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:50:29+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=8169/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:55:31+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:55:31+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T18:55:42+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T19:30:19+0200 trigger=hook:tree-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=tree-mode cmd=node pid=7851 alt=0 mouse=0 history=1128/20000 client=/dev/ttys003 tty=/dev/ttys003 key_table=root
2026-06-24T19:30:20+0200 trigger=hook: session=servers window=1:✓ jarvis pane=%4 mode= cmd=zsh pid=3662 alt=0 mouse=0 history=6/20000 client=/dev/ttys003 tty=/dev/ttys003 key_table=root
2026-06-24T19:44:48+0200 trigger=hook:tree-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=tree-mode cmd=node pid=7851 alt=0 mouse=0 history=1128/20000 client=/dev/ttys003 tty=/dev/ttys003 key_table=root
2026-06-24T19:44:49+0200 trigger=hook: session=servers window=1:✓ jarvis pane=%4 mode= cmd=node pid=3662 alt=0 mouse=0 history=1371/20000 client=/dev/ttys003 tty=/dev/ttys003 key_table=root
2026-06-24T20:10:12+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:10:12+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:10:14+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:10:15+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:10:15+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%6 mode=copy-mode cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:10:20+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%6 mode= cmd=node pid=7851 alt=0 mouse=0 history=913/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:26+0200 trigger=WheelUpPane session=AI window=3:tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=627/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:26+0200 trigger=hook:copy-mode session=AI window=3:tate-big-biznis pane=%30 mode=copy-mode cmd=node pid=88167 alt=0 mouse=0 history=627/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:27+0200 trigger=hook: session=AI window=3:tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=627/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:29+0200 trigger=WheelUpPane session=AI window=3:tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=627/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:29+0200 trigger=hook:copy-mode session=AI window=3:tate-big-biznis pane=%30 mode=copy-mode cmd=node pid=88167 alt=0 mouse=0 history=627/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:35+0200 trigger=hook: session=AI window=3:tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=659/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:37+0200 trigger=WheelUpPane session=AI window=3:✓ tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=659/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:27:37+0200 trigger=hook:copy-mode session=AI window=3:✓ tate-big-biznis pane=%30 mode=copy-mode cmd=node pid=88167 alt=0 mouse=0 history=659/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:28:24+0200 trigger=hook: session=AI window=3:✓ tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=659/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:31:11+0200 trigger=hook:tree-mode session=AI window=3:tate-big-biznis pane=%30 mode=tree-mode cmd=node pid=88167 alt=0 mouse=0 history=724/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:31:12+0200 trigger=hook: session=servers window=1:✓ jarvis pane=%4 mode= cmd=node pid=3662 alt=0 mouse=0 history=1891/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:31:57+0200 trigger=hook:tree-mode session=servers window=1:jarvis pane=%4 mode=tree-mode cmd=node pid=3662 alt=0 mouse=0 history=1451/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:31:57+0200 trigger=hook: session=AI window=3:tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=1317/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:31:58+0200 trigger=hook:tree-mode session=AI window=3:tate-big-biznis pane=%30 mode=tree-mode cmd=node pid=88167 alt=0 mouse=0 history=604/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:31:59+0200 trigger=hook: session=servers window=1:jarvis pane=%4 mode= cmd=node pid=3662 alt=0 mouse=0 history=1452/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:33:50+0200 trigger=WheelUpPane session=servers window=1:✓ jarvis pane=%4 mode= cmd=node pid=3662 alt=0 mouse=0 history=1527/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:33:50+0200 trigger=hook:copy-mode session=servers window=1:✓ jarvis pane=%4 mode=copy-mode cmd=node pid=3662 alt=0 mouse=0 history=1527/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:34:01+0200 trigger=hook: session=servers window=1:✓ jarvis pane=%4 mode= cmd=node pid=3662 alt=0 mouse=0 history=1527/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:49:17+0200 trigger=WheelUpPane session=AI window=2:✓ tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=2087/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:49:17+0200 trigger=hook:copy-mode session=AI window=2:✓ tate-big-biznis pane=%30 mode=copy-mode cmd=node pid=88167 alt=0 mouse=0 history=2087/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-24T20:49:18+0200 trigger=hook: session=AI window=2:✓ tate-big-biznis pane=%30 mode= cmd=node pid=88167 alt=0 mouse=0 history=2087/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T13:16:40+0200 trigger=prefix-[ session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=540/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T13:16:40+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=540/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T13:16:45+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=561/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:22+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=765/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:22+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=765/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:29+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=747/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:34+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2360/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:34+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2360/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:38+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2342/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:39+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2342/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:22:39+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2342/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:23:00+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2342/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:24:30+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2399/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:24:30+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2399/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:24:38+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2399/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:25:23+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2399/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:25:23+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2399/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:25:24+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2399/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:36+0200 trigger=hook:tree-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=tree-mode cmd=node pid=8950 alt=0 mouse=0 history=1908/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:37+0200 trigger=hook: session=servers window=1:✓ jarvis pane=%4 mode= cmd=zsh pid=9074 alt=0 mouse=0 history=4/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:42+0200 trigger=hook:tree-mode session=servers window=2:[tmux] pane=%6 mode=tree-mode cmd=zsh pid=21097 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:42+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1908/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:44+0200 trigger=hook:tree-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=tree-mode cmd=node pid=8950 alt=0 mouse=0 history=1908/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:44+0200 trigger=hook: session=servers window=2:zsh pane=%6 mode= cmd=zsh pid=21097 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:55+0200 trigger=hook:tree-mode session=servers window=2:tate-big-biznis pane=%6 mode=tree-mode cmd=node pid=21097 alt=0 mouse=0 history=2628/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:47:55+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1908/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:48:26+0200 trigger=hook:tree-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=tree-mode cmd=node pid=8950 alt=0 mouse=0 history=1908/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:48:26+0200 trigger=hook: session=servers window=2:✓ tate-big-biznis pane=%6 mode= cmd=node pid=21097 alt=0 mouse=0 history=2648/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:48:34+0200 trigger=MouseDrag1Pane session=servers window=2:✓ tate-big-biznis pane=%6 mode= cmd=node pid=21097 alt=0 mouse=0 history=2648/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:48:34+0200 trigger=hook:copy-mode session=servers window=2:✓ tate-big-biznis pane=%6 mode=copy-mode cmd=node pid=21097 alt=0 mouse=0 history=2648/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:48:35+0200 trigger=hook: session=servers window=2:✓ tate-big-biznis pane=%6 mode= cmd=node pid=21097 alt=0 mouse=0 history=2648/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:50:06+0200 trigger=WheelUpPane session=servers window=2:tate-big-biznis pane=%6 mode= cmd=node pid=21097 alt=0 mouse=0 history=2660/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:50:06+0200 trigger=hook:copy-mode session=servers window=2:tate-big-biznis pane=%6 mode=copy-mode cmd=node pid=21097 alt=0 mouse=0 history=2660/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T14:50:07+0200 trigger=hook: session=servers window=2:tate-big-biznis pane=%6 mode= cmd=node pid=21097 alt=0 mouse=0 history=2660/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T17:02:06+0200 trigger=WheelUpPane session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=9603/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T17:02:06+0200 trigger=hook:copy-mode session=AI window=3:graphwar pane=%9 mode=copy-mode cmd=node pid=42266 alt=0 mouse=0 history=9603/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T17:02:08+0200 trigger=hook: session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=9603/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T17:02:29+0200 trigger=WheelUpPane session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=1640/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T17:02:29+0200 trigger=hook:copy-mode session=AI window=3:graphwar pane=%9 mode=copy-mode cmd=node pid=42266 alt=0 mouse=0 history=1640/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T17:02:31+0200 trigger=hook: session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=1640/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T20:00:05+0200 trigger=WheelUpPane session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=3195/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T20:00:05+0200 trigger=hook:copy-mode session=AI window=3:graphwar pane=%9 mode=copy-mode cmd=node pid=42266 alt=0 mouse=0 history=3195/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T20:03:05+0200 trigger=hook: session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=3575/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T20:06:48+0200 trigger=WheelUpPane session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=3858/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T20:06:48+0200 trigger=hook:copy-mode session=AI window=3:graphwar pane=%9 mode=copy-mode cmd=node pid=42266 alt=0 mouse=0 history=3858/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T20:06:50+0200 trigger=hook: session=AI window=3:graphwar pane=%9 mode= cmd=node pid=42266 alt=0 mouse=0 history=3870/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:40+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:40+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:47+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:48+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:48+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:54+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:56+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:19:56+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:20:04+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:21:21+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:21:21+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:21:22+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2930/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-25T22:27:52+0200 trigger=hook:tree-mode session=servers window=2:✓ tate-big-biznis pane=%6 mode=tree-mode cmd=node pid=21097 alt=0 mouse=0 history=2514/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-25T22:27:52+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2983/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-25T22:28:26+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2977/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-25T22:28:26+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2977/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-25T22:28:28+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2977/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-26T00:14:55+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4137/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T00:14:55+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=4137/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T00:15:18+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4203/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:25:05+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=709/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:25:06+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=709/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:25:11+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=709/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:30:25+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=792/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:30:25+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=792/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:30:29+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=792/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:42:34+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1013/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:42:34+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1013/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T13:42:35+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1013/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:00:27+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=666/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:00:27+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1129/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:00:29+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1129/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:13:49+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1341/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:13:49+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1341/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:14:09+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1341/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:34:19+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1945/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:34:19+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1945/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:34:30+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1945/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:34:33+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1945/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:34:33+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1945/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:34:34+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1945/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:38:41+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1979/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:38:41+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1979/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:38:58+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1979/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:50:50+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3038/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:50:50+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3038/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T14:51:06+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3038/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:35:25+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3809/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:35:25+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3809/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:35:28+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3809/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:35:28+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3809/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:35:28+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3809/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:35:38+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3809/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:45:28+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3963/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:45:28+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3963/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T17:45:48+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3963/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:36:46+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=611/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:36:46+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=611/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:37:15+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=635/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:37:17+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=635/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:37:17+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=635/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:37:39+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=635/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:41:48+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:41:48+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:42:09+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:45:58+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=742/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:45:58+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=742/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:46:01+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=725/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:49:12+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=856/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:49:12+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=856/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:49:13+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=856/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:51:57+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:51:57+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:53:19+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1600/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:55:47+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1757/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:55:47+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1757/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T18:55:52+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1742/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:03:41+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2064/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:03:41+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2064/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:04:02+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2064/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:07:35+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2155/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:07:35+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2155/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:08:03+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2155/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:08:23+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:08:23+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:08:34+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2197/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:08:35+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2197/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:08:35+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2197/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:09:07+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2197/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:11:26+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2248/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:11:26+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2248/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:11:35+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2263/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:41:35+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2582/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:41:35+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2582/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:54:40+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2767/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:54:41+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2767/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:54:41+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2767/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:54:53+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2767/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:55:01+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2767/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:55:01+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2767/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:55:07+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2767/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:56:13+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2806/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:56:13+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2806/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T19:56:48+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2806/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T21:30:39+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3526/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T21:30:39+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3526/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T21:30:54+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3526/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:01:27+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1092/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:01:27+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1092/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:01:33+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1092/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:02:55+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1221/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:02:55+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1221/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:03:01+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1221/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:25:53+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1704/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:25:53+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=1704/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T22:26:25+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=1704/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T23:28:46+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3030/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T23:28:46+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3030/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-26T23:28:53+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3030/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:05:03+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3030/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:05:03+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3030/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:05:31+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3012/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:12:17+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3303/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:12:17+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3303/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:12:34+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3303/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:26:55+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:26:55+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:26:56+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:26:57+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:26:57+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:27:00+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3363/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:45:21+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:45:21+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:45:26+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3381/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:52:43+0200 trigger=WheelUpPane session=AI window=3:✓ wiki pane=%20 mode= cmd=node pid=39405 alt=0 mouse=0 history=202/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:52:43+0200 trigger=hook:copy-mode session=AI window=3:✓ wiki pane=%20 mode=copy-mode cmd=node pid=39405 alt=0 mouse=0 history=202/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T00:52:50+0200 trigger=hook: session=AI window=3:✓ wiki pane=%20 mode= cmd=node pid=39405 alt=0 mouse=0 history=202/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T11:50:39+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3969/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T11:50:39+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3969/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T11:50:49+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3954/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:01:27+0200 trigger=WheelUpPane session=AI window=5:✓ wiki pane=%25 mode= cmd=node pid=26231 alt=0 mouse=0 history=206/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:01:27+0200 trigger=hook:copy-mode session=AI window=5:✓ wiki pane=%25 mode=copy-mode cmd=node pid=26231 alt=0 mouse=0 history=206/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:01:37+0200 trigger=hook: session=AI window=5:✓ wiki pane=%25 mode= cmd=node pid=26231 alt=0 mouse=0 history=206/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:03:14+0200 trigger=WheelUpPane session=AI window=3:✓ wiki pane=%23 mode= cmd=node pid=24035 alt=0 mouse=0 history=645/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:03:14+0200 trigger=hook:copy-mode session=AI window=3:✓ wiki pane=%23 mode=copy-mode cmd=node pid=24035 alt=0 mouse=0 history=645/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:05:07+0200 trigger=hook: session=AI window=3:✓ wiki pane=%23 mode= cmd=node pid=24035 alt=0 mouse=0 history=645/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:08:31+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4148/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:08:31+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=4148/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:08:32+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4148/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:08:34+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4148/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:08:34+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=4148/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:08:36+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4148/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:21:19+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2883/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:21:19+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2883/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:25:22+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2883/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:27:28+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2883/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:27:28+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2883/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:41:15+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4357/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:41:17+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4357/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:41:17+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=4357/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T12:41:22+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4357/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:23:25+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2948/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:23:25+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=2948/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:23:50+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=2980/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:25:16+0200 trigger=prefix-[ session=AI window=3:✓ SSD pane=%26 mode= cmd=node pid=49031 alt=0 mouse=0 history=161/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:25:16+0200 trigger=hook:copy-mode session=AI window=3:✓ SSD pane=%26 mode=copy-mode cmd=node pid=49031 alt=0 mouse=0 history=161/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:25:22+0200 trigger=hook: session=AI window=3:✓ SSD pane=%26 mode= cmd=node pid=49031 alt=0 mouse=0 history=161/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:26:25+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3103/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:26:25+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3103/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:26:59+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3103/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T14:45:58+0200 trigger=hook:tree-mode session=AI window=2:Code-JEPA pane=%27 mode=tree-mode cmd=node pid=61479 alt=0 mouse=0 history=51/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T14:45:59+0200 trigger=hook: session=servers window=2:✓ tate-big-biznis pane=%6 mode= cmd=node pid=21097 alt=0 mouse=0 history=5067/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T14:46:16+0200 trigger=hook:tree-mode session=servers window=1:jarvis pane=%4 mode=tree-mode cmd=node pid=9074 alt=0 mouse=0 history=1472/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T14:46:17+0200 trigger=hook: session=servers window=1:jarvis pane=%4 mode= cmd=node pid=9074 alt=0 mouse=0 history=1472/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T14:47:10+0200 trigger=hook:tree-mode session=servers window=1:jarvis pane=%4 mode=tree-mode cmd=node pid=9074 alt=0 mouse=0 history=1518/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T14:47:10+0200 trigger=hook: session=AI window=2:Code-JEPA pane=%27 mode= cmd=node pid=61479 alt=0 mouse=0 history=0/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T15:26:44+0200 trigger=hook:tree-mode session=AI window=1:✓ Code-JEPA pane=%1 mode=tree-mode cmd=node pid=8950 alt=0 mouse=0 history=3726/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T15:26:44+0200 trigger=hook: session=servers window=1:✓ jarvis pane=%4 mode= cmd=node pid=9074 alt=0 mouse=0 history=1540/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T15:26:51+0200 trigger=hook:tree-mode session=servers window=2:✓ tate-big-biznis pane=%6 mode=tree-mode cmd=zsh pid=21097 alt=0 mouse=0 history=2695/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T15:26:52+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=10653/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T15:46:34+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4043/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T15:46:34+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=4043/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T15:46:36+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4043/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T15:51:28+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3953/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T15:51:28+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=3953/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T15:51:33+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=3953/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:18:28+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=4815/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:18:28+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%38 mode=copy-mode cmd=node pid=3830 alt=0 mouse=0 history=4815/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:19:02+0200 trigger=hook: session=AI window=2:✓ wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=4815/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:19:12+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4478/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:19:13+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=4478/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:19:13+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4478/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:20:33+0200 trigger=WheelUpPane session=AI window=2:wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=5870/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T16:20:33+0200 trigger=hook:copy-mode session=AI window=2:wiki pane=%38 mode=copy-mode cmd=node pid=3830 alt=0 mouse=0 history=5870/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T16:20:35+0200 trigger=hook: session=AI window=2:wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=5870/20000 client=/dev/ttys000 tty=/dev/ttys000 key_table=root
2026-06-27T16:20:59+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4539/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:20:59+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=8950 alt=0 mouse=0 history=4539/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:21:04+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=4539/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:27:22+0200 trigger=WheelUpPane session=AI window=3:wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1489/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:27:22+0200 trigger=hook:copy-mode session=AI window=3:wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1489/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:27:24+0200 trigger=hook: session=AI window=3:wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1489/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:30:21+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=122/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:30:21+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%38 mode=copy-mode cmd=node pid=3830 alt=0 mouse=0 history=122/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:30:27+0200 trigger=hook: session=AI window=2:✓ wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=122/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:30:55+0200 trigger=WheelUpPane session=AI window=2:wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=130/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:30:55+0200 trigger=hook:copy-mode session=AI window=2:wiki pane=%38 mode=copy-mode cmd=node pid=3830 alt=0 mouse=0 history=130/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:31:05+0200 trigger=hook: session=AI window=2:✓ wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=160/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:32:49+0200 trigger=WheelUpPane session=AI window=3:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1588/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:32:49+0200 trigger=hook:copy-mode session=AI window=3:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1588/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:33:20+0200 trigger=hook: session=AI window=3:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1588/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:33:40+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=4905/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:33:40+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%38 mode=copy-mode cmd=node pid=3830 alt=0 mouse=0 history=4905/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:33:42+0200 trigger=hook: session=AI window=2:✓ wiki pane=%38 mode= cmd=node pid=3830 alt=0 mouse=0 history=4905/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:33:46+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:33:46+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:33:48+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:07+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:07+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:11+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:25+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:25+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:52+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:54+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:54+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:34:55+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1673/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:35:48+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:35:48+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:36:31+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:36:33+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:36:33+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:36:35+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:36:36+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:36:36+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:37:25+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1802/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:53:56+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1898/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T16:53:56+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1898/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:01:30+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=2266/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:19:21+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1898/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:19:21+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1898/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:20:14+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1898/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:21:15+0200 trigger=WheelUpPane session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1986/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:21:15+0200 trigger=hook:copy-mode session=AI window=2:✓ wiki pane=%42 mode=copy-mode cmd=node pid=13331 alt=0 mouse=0 history=1986/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:21:39+0200 trigger=hook: session=AI window=2:✓ wiki pane=%42 mode= cmd=node pid=13331 alt=0 mouse=0 history=1986/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:28:27+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%48 mode= cmd=nvim pid=34813 alt=1 mouse=1 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:28:27+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%48 mode= cmd=nvim pid=34813 alt=1 mouse=1 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:28:57+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%1 mode= cmd=node pid=8950 alt=0 mouse=0 history=850/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:30:10+0200 trigger=WheelUpPane session=AI window=2:✓ antonhristov pane=%47 mode= cmd=node pid=33852 alt=0 mouse=0 history=671/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:30:10+0200 trigger=hook:copy-mode session=AI window=2:✓ antonhristov pane=%47 mode=copy-mode cmd=node pid=33852 alt=0 mouse=0 history=671/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:30:18+0200 trigger=hook: session=AI window=2:✓ antonhristov pane=%47 mode= cmd=node pid=33852 alt=0 mouse=0 history=671/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:30:18+0200 trigger=WheelUpPane session=AI window=2:✓ antonhristov pane=%47 mode= cmd=node pid=33852 alt=0 mouse=0 history=671/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:30:18+0200 trigger=hook:copy-mode session=AI window=2:✓ antonhristov pane=%47 mode=copy-mode cmd=node pid=33852 alt=0 mouse=0 history=671/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:30:24+0200 trigger=hook: session=AI window=2:✓ antonhristov pane=%47 mode= cmd=node pid=33852 alt=0 mouse=0 history=671/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:38:42+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=1322/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:38:42+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=1322/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:38:59+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=1342/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:59:47+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=9855/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:59:47+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=9855/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:59:48+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=9855/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:59:48+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=9855/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T17:59:48+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=9855/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:00:04+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=9855/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:03:00+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=10178/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:03:00+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=10178/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:03:12+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=10444/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:03:38+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=10520/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:03:38+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=10520/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:03:45+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=10552/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:06:36+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=10856/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:06:36+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=10856/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:06:37+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=10944/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:11:15+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=11908/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:11:15+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=11908/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:11:28+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=11915/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:18:34+0200 trigger=WheelUpPane session=AI window=1:✓ Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=12492/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:18:34+0200 trigger=hook:copy-mode session=AI window=1:✓ Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=12492/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:19:03+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=12492/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:19:31+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=12545/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:19:31+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=12545/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:20:40+0200 trigger=hook: session=AI window=1:✓ Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=12613/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:32:48+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=10364/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:32:48+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=12316/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:32:49+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=13033/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:32:50+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=13033/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:32:50+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=13033/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:32:50+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=13034/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:38:20+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=18994/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:38:20+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=18994/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:38:28+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=18994/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:57:57+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14477/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:57:57+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=14481/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T18:57:58+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14485/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:02:19+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:02:19+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:02:20+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:02:53+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:02:53+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:03:08+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:08:15+0200 trigger=WheelUpPane session=AI window=2:zsh pane=%57 mode= cmd=zsh pid=71505 alt=0 mouse=0 history=95/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:08:15+0200 trigger=hook:copy-mode session=AI window=2:[tmux] pane=%57 mode=copy-mode cmd=zsh pid=71505 alt=0 mouse=0 history=95/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:08:20+0200 trigger=hook: session=AI window=2:zsh pane=%57 mode= cmd=zsh pid=71505 alt=0 mouse=0 history=95/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:12:33+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:12:33+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%50 mode=copy-mode cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:12:34+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=14731/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:25:00+0200 trigger=WheelUpPane session=AI window=3:node pane=%62 mode= cmd=node pid=81152 alt=0 mouse=0 history=5189/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:25:00+0200 trigger=hook:copy-mode session=AI window=3:[tmux] pane=%62 mode=copy-mode cmd=node pid=81152 alt=0 mouse=0 history=5189/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:25:01+0200 trigger=hook: session=AI window=3:node pane=%62 mode= cmd=node pid=81152 alt=0 mouse=0 history=5189/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:25:25+0200 trigger=WheelUpPane session=AI window=3:node pane=%62 mode= cmd=node pid=81152 alt=0 mouse=0 history=5189/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:25:25+0200 trigger=hook:copy-mode session=AI window=3:[tmux] pane=%62 mode=copy-mode cmd=node pid=81152 alt=0 mouse=0 history=5189/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:26:02+0200 trigger=hook: session=AI window=3:node pane=%62 mode= cmd=node pid=81152 alt=0 mouse=0 history=5189/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:51:49+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%50 mode= cmd=node pid=39973 alt=0 mouse=0 history=15642/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:51:50+0200 trigger=WheelUpPane session=AI window=1:zsh pane=%0 mode= cmd=zsh pid=90513 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:51:50+0200 trigger=hook:copy-mode session=AI window=1:zsh pane=%0 mode=copy-mode cmd=zsh pid=90513 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:51:51+0200 trigger=hook: session=AI window=1:[tmux] pane=%0 mode= cmd=zsh pid=90513 alt=0 mouse=0 history=0/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:52:16+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3439/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:52:16+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=91772 alt=0 mouse=0 history=3439/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:52:17+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3439/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:40+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:40+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:40+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:40+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:40+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:40+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:41+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:42+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3586/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:43+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:44+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:45+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:45+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:45+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:45+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:45+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:54+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3652/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3653/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3653/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3653/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:55+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:56+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:57+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:57+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:54:57+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1194/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:02+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:03+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3682/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3683/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3683/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3683/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3683/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3683/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3683/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3683/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3684/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3685/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:04+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3686/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3687/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3688/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:05+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3689/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3690/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3693/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:06+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:07+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:08+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:55:09+0200 trigger=WheelUpPane-blocked session=AI window=2:node pane=%6 mode= cmd=node pid=93349 alt=0 mouse=0 history=1196/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:58:51+0200 trigger=WheelUpPane session=AI window=4:node pane=%8 mode= cmd=node pid=98358 alt=0 mouse=0 history=215/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:58:51+0200 trigger=hook:copy-mode session=AI window=4:[tmux] pane=%8 mode=copy-mode cmd=node pid=98358 alt=0 mouse=0 history=215/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:58:55+0200 trigger=hook: session=AI window=4:node pane=%8 mode= cmd=node pid=98358 alt=0 mouse=0 history=215/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:59:01+0200 trigger=WheelUpPane session=AI window=4:node pane=%8 mode= cmd=node pid=98358 alt=0 mouse=0 history=5190/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:59:01+0200 trigger=hook:copy-mode session=AI window=4:node pane=%8 mode=copy-mode cmd=node pid=98358 alt=0 mouse=0 history=5190/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T19:59:34+0200 trigger=hook: session=AI window=3:node pane=%7 mode= cmd=node pid=97824 alt=0 mouse=0 history=6/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:00:17+0200 trigger=WheelUpPane session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3987/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:00:17+0200 trigger=hook:copy-mode session=AI window=1:Code-JEPA pane=%1 mode=copy-mode cmd=node pid=91772 alt=0 mouse=0 history=3987/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:00:57+0200 trigger=hook: session=AI window=1:Code-JEPA pane=%1 mode= cmd=node pid=91772 alt=0 mouse=0 history=3987/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:01:42+0200 trigger=WheelUpPane session=AI window=3:node pane=%9 mode= cmd=node pid=99275 alt=0 mouse=0 history=1328/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:01:42+0200 trigger=hook:copy-mode session=AI window=3:[tmux] pane=%9 mode=copy-mode cmd=node pid=99275 alt=0 mouse=0 history=1328/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:02:03+0200 trigger=hook: session=AI window=3:node pane=%9 mode= cmd=node pid=99275 alt=0 mouse=0 history=1328/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:02:55+0200 trigger=WheelUpPane session=AI window=2:node pane=%7 mode= cmd=node pid=97824 alt=0 mouse=0 history=2773/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root
2026-06-27T20:02:55+0200 trigger=hook:copy-mode session=AI window=2:[tmux] pane=%7 mode=copy-mode cmd=node pid=97824 alt=0 mouse=0 history=2773/20000 client=/dev/ttys001 tty=/dev/ttys001 key_table=root

```
