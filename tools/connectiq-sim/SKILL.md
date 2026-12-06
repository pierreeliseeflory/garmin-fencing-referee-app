---
name: connectiq-sim
description: Launch the Connect IQ fr965 simulator headlessly, push builds, screenshot the watch face, and drive touch/keys for fencing-referee. Use ./simctl (start/push/shot/tap/key).
---

# connectiq-sim — simulator loop for `fencing-referee` (fr965)

Launch the Connect IQ simulator headlessly, push a build, capture the watch face, and send
input so the Monkey C app can be developed/debugged visually. Entry point: **`./simctl`**.

**Layout** — this folder is *source only* (`SKILL.md`, `simctl`); it is never written to. All
generated state — the private simulator `$HOME`, pid files, logs, the geometry cache, and every
screenshot — lives in **`fencing-referee/.ciqsim/`** (gitignored). Reset everything with
`rm -rf ../../.ciqsim` or just `./simctl stop`.

## Loop

```bash
cd /workspaces/Garmin/fencing-referee/tools/connectiq-sim
./simctl start        # Xvfb + simulator (private HOME, port 1234)
./simctl push         # build bin/fencingreferee.prg + push; console -> .ciqsim/console.log
./simctl shot         # .ciqsim/frame.png (window) + .ciqsim/screen.png (454x454 watch face)
./simctl tap 91 227   # touch (framebuffer coords); red ~91,227  green ~363,227  timer ~227,102
./simctl key Menu     # hardware key; Escape = back
./simctl status       # pids / port / window id / geometry
./simctl stop         # kill only what this tool started
```

Read `.ciqsim/screen.png` directly with the image-capable read tool. After editing `source/*.mc`,
re-run `./simctl push` — keep the simulator alive; cold starts are slow, re-pushing is cheap.

## Commands

`start` `stop` `status` `build` `push` `shot [name]` `calib` `key <sym>` `click x y`
`tap x y` `button <enter|up|menu|down|esc>`

Overrides: `CIQSIM_OUT` (output dir, default `fencing-referee/.ciqsim`), `CIQSIM_DISPLAY`
(`:97`), `CIQSIM_PORT` (`1234`), `CIQSIM_SCREEN` (`1280x1024x24`).

## Gotchas that make it work

- **Display**: host `:0` refuses connections; the container's `WAYLAND_DISPLAY` would render on
  the user's desktop. Every X call uses `env -u WAYLAND_DISPLAY DISPLAY=:97` (own Xvfb).
- **Private HOME** (`.ciqsim/home`): symlinks SDK `Sdks/Devices/Fonts`, owns `simulator.ini`
  (`LastUsedDevice=fr965`) so the user's config is untouched. The sim writes its pid to
  `$HOME/Sim-$USER`; `simctl` reads that. Shell port `SHELL_SERVER_PORT=1234` (monkeydo scans
  1234..1238, first responder wins). Cold start can exceed 45 s; `start` polls ~90 s.
- **Detachment**: `start`/`push` use `setsid nohup … </dev/null &`; a plain `&` child is reaped
  when the calling tool call ends.
- **Input**: touch = `xdotool mousemove --window <id> x y click 1`. Hardware keys need the
  pointer **inside the window** + `windowfocus <id>` + XTest `key --clearmodifiers <sym>`
  (`simctl key` does all three); `key --window` (XSendEvent) is ignored, and keys with the
  pointer outside the window are dropped. Sending a key immediately after a rapid tap can be
  dropped — re-issue. Synthetic mouse clicks on hardware-button rects do not register.
  **Escape on the top-level view exits the app** (blue play triangle); re-`push` to relaunch.
  Confirm input with `compare -metric RMSE before.png screen.png null:` (0 = ignored).
- **Before push** the window is a small grey panel (menu bar only); it becomes 682x960 once
  fr965 loads. Grey ≠ broken.

## Geometry (`.ciqsim/geom.env`, re-derive with `calib`)

Loaded window 682x960; case artwork offset (1,26); framebuffer crop **`454x454+114+259`**.
`calib` scales for other window sizes and runs automatically inside `shot`/`tap`/`key` (the
window size changes grey→loaded, so a cached rect can be stale). Hardware buttons are pressed
via `key`/`button` (enter→Return, up→Up, menu→Menu, down→Down, esc→Escape).

## Reading a capture

Mostly-black face = the app's `dc.clear()`. The coloured rectangles + white grid are the app's
intentional `drawReferenceLines()` debug overlay. Light pixels at the four corners of
`.ciqsim/screen.png` confirm correct round clipping.

## Shared workspace

Other agents / the user's VS Code sim share this container: keep your own display, port,
`$HOME`, filenames. **Never `pkill -f`** (matches your own shell); kill recorded pids. The repo
has no git commits — don't rely on git to recover files; don't edit app sources unless asked.