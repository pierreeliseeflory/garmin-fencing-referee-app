# Fencing referee companion

A Connect IQ watch app for refereeing fencing bouts: score for both fencers, cards, the bout
clock and the period structure, on the wrist.

## Requirements

- Docker + VS Code Dev Containers (the supported path)
- A Garmin developer signing key
- X11 reaching the container, for the simulator

## Setup

### Container

The devcontainer at `../.devcontainer` installs a JRE, the X11/GL libraries the simulator
needs, and the Connect IQ **SDK Manager** — but not the SDK itself. Start the manager once and
install the SDK plus the device files you target; they are downloaded after a Garmin login and
persist in named volumes, so a container rebuild keeps them.

```bash
sdkmanager
```

`~/.Garmin/ConnectIQ/current-sdk.cfg` records the active SDK, and `.bashrc` puts its `bin/`
on `PATH`.

### Command-line build

Useful when scripting, and it is what was verified during setup:

```bash
monkeyc -w -y /workspaces/Garmin/developer_key -f monkey.jungle -d fr965 -o bin/fencingreferee.prg
```

Two flags that cost me time: **`-d` is the device, `-t` is `--unit-test`** (`-t fr965` prints a
usage dump and exits 101, which looks like a broken toolchain but isn't), and **`-y` is
mandatory**.

## Project layout

```
source/            Monkey C app code
  fencing-refereeApp.mc        app entry point; also holds the timer/scoreboard globals
  fencing-refereeView.mc       layout + drawing
  fencing-refereeDelegate.mc   touch/key input handling
  fencing-refereeMenuDelegate  menu (reset)
  fencingTimer.mc              bout + action clock
  fencing-refereeScoreBoard.mc scores and cards
resources/
  layouts/layout.xml   the whole screen, declared as labels + touch buttons
  menus/menu.xml       reset menu item
  strings/strings.xml  app name, menu labels
  drawables/           launcher icon, card shapes
bin/               build output (gitignored)
manifest.xml       app id, type, target products (compiler-managed)
```