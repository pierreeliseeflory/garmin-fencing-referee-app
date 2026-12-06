# Backlog — fencing-referee

2026-12-02 review (code + fr965 simulator). Nothing fixed yet.
**P0** blocks real use · **P1** needed for v1 · **P2** polish. Start with: B1–B4, F1, S1.
Sim proof (`.ciqsim/`): `after_timer_tap.png` = clock 2× fast · `after_reset2.png` + `after_one_more2.png` = Reset keeps score (next tap 0→4) · every shot shows the debug overlay.

## Bugs

- **B1 P0** Clock ~2× fast: `interval=1` passed as *ms* to `Timer.Timer.start`, ticks are tenths. Derive display from elapsed real time, not fire counts. `fencingTimer.mc`
- **B2 P0** Bout lasts 6 s: `boutDuration=3*2*10` = 60 ticks (`0:6:0`). Replace via F1.
- **B3 P0** Menu "Reset" resets clock only; scores/cards survive. `MenuDelegate`
- **B4 P0** `onShow` paints scores "0" without resetting the model → display lies. `View`
- **B5 P1** Two score models; `scoreBoard`, `onClickCounter` (builds nonexistent ids), `delegate.reset()` all dead code.
- **B6 P1** 1-minute tone re-fires every tick (no latch). `update()`
- **B7 P1** Resume zeroes the action clock (`runningTime=0` in `toggle()`).
- **B8 P1** `"hundredths"` keys hold tenths; épée hundredths unrepresentable.
- **B9 P2** No zero-padding: clock reads `0:6:0`.
- **B10 P2** Leftovers: green label text "Red points", unused `prompt` string, unused `cards` drawable.
- **B11 P1** Touch targets ~1.4×2.1 mm (20×30 px card buttons); absolute px breaks other resolutions.
- **B12 P2** No bout lifecycle: no restart after expiry, no running/paused indicator.
- **B13 P1** No persistence: exiting the app loses the bout.

## Features

- **F1 P0** Weapon + format config: sabre/foil/épée, 5/15 touches, bout length, épée hundredths.
- **F2 P1** Periods + breaks (README promises them; absent).
- **F3 P1** Card rules, not counters: red = point to opponent, 2nd yellow → red, P-cards, black.
- **F4 P1** Touch cap, winner display, sudden-death priority minute.
- **F5 P1** Undo / decrement for mis-taps.
- **F6 P1** Physical-key scoring/clock (touch-only today).
- **F7 P1** Vibration on taps + end-of-bout; verify tones audible on fr965 (no loudspeaker).
- **F8 P2** Keep backlight on while clock runs.
- **F9 P2** Fencer names / L-R labels (color-blind safe).
- **F10 P1** Single app-owned model; view renders, delegate mutates. Unblocks B3–B5, F5, B13.
- **F11 P2** Bout history / export.

## Shipping

- **S1 P0** Remove/gate `drawReferenceLines()` debug overlay.
- **S2 P1** Remove per-frame `System.println` spam.
- **S3 P1** Zero-padded clock, bigger score fonts, %-only layout; add a 240×240 target.
- **S4 P1** Unit tests (`Toybox.Test`): time formatting, clock states, card/score rules.
- **S5 P1** First git commit (repo has zero).
- **S6 P2** Key path: key moved to `~/.connectiq/developer_key.der` (2026-12-02, host bind mount); `simctl`, README, CLAUDE.md and Machine settings still point at the old path — update them.
- **S7 P2** Store listing: name, icon audit, screenshots, description, privacy.
- **S8 P1** On-device checklist: alerts, screen timeout, sweat/glove touch, battery, relaunch.
- **S9 P2** Manifest: `minApiLevel` vs target fleet; empty permissions OK.
- **S10 P2** Docs: README file list, unused strings, CLAUDE.md state line.
- **S11 P2** Store beta with referee users.

## Decisions (block P0 fixes)

1. Action clock: per-action vs cumulative across halte/resume; keep running while menu open?
2. Reset granularity: clock / scores / new bout as separate actions?
3. Base time unit: tenths vs hundredths.
4. Which card rules the app enforces vs merely records.