# CLAUDE.md — fencing-referee

Connect IQ (Monkey C) watch app for refereeing fencing bouts. The owner referees live with it,
so correctness under pressure beats feature count. Primary weapon **sabre**; weapon and match
format are meant to be configurable.

The goal is to have a functionning fencing time and score keeping app.

## State

Early prototype: ~390 lines across 6 sources, builds clean for `fr965`.

## Build

```bash
monkeyc -w -y /workspaces/Garmin/developer_key -f monkey.jungle -d fr965 -o bin/fencingreferee.prg
```

Verified: this prints `BUILD SUCCESSFUL`. Normal workflow is **F5** (VS Code Run and Debug),
which compiles, launches the simulator and pushes.

- **`-d` is the device; `-t` is `--unit-test`.** `-t fr965` prints a usage dump and exits 101,
  which looks like a broken toolchain but isn't.
- **`-y <key>` is mandatory** in SDK 9.3 — every build is rejected without it.
- The key lives at `/workspaces/Garmin/developer_key`, one level **above** the repo root, so it
  can never be committed. Don't move it inside the tree.
- `devcontainer.json` sets `monkeyC.developerKeyPath` to `/home/vscode/.connectiq/developer_key.der`,
  which **does not exist**; the real value comes from the container's Machine settings. A rebuilt
  container loses it.
- `monkeyc` reaches `PATH` via `.bashrc` reading `~/.Garmin/ConnectIQ/current-sdk.cfg`;
  non-login shells may miss it.
- The simulator needs an X authorization cookie, not just the mounted socket.
  `xdpyinfo` → `Authorization required` means F5 will build and then show nothing.

## Devices

Only `fr965` has device files installed, so it is the only valid target. Adding one means
downloading it in `sdkmanager` **and** editing `manifest.xml` `<iq:products>`.

The fr965 screen is **round, 466×466 AMOLED**. A second target is only worth having if its
resolution differs (`fenix7` = 240×240), because that is what forces the layout to stay
resolution-independent. The current absolute-pixel button sizes (`width="20" height="30"` in
`layout.xml`) will not survive that.

## Unit tests

Framework is "Run No Evil" (`import Toybox.Test`), confirmed from the SDK docs. A test is a
function annotated `(:test)`, taking a `Test.Logger`, returning `Lang.Boolean` (`true` = pass);
methods inside a class or custom module must be `static`; tests are compiled out of normal
builds, so `monkeyc -t` then `monkeydo <prg> <device> -t`. `monkeydo`'s positional order is
**executable then device**, so the device is not optional. None of this is set up yet — it is a
planning item, not an existing harness.


## Time units

Decide units once, in one place, or this breaks again.

- `Timer.Timer.start(callback, time, repeat)` — **`time` is in milliseconds.** This is the trap
  behind defect 1.
- Fencing clocks count tenths of a second (sabre/foil) and hundredths (épée end-of-bout). Store
  an integer tick count and convert only when rendering.
- `Timer.Timer` is not precise enough to accumulate tenths over minutes. Prefer
  `WatchUi.Ticker` with `Ticker.SYSTEM_TICK_COUNTER`, or hold a deadline timestamp and derive
  the display from elapsed real time — accumulating ticks drifts and breaks when backgrounded.
