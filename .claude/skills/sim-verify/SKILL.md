---
name: sim-verify
description: Verify Totem Range in wow-ui-sim, by test run and by looking at a rendered action bar. Use after changing TotemRange.lua, tests, or anything that affects the dots drawn on action buttons, and before saying a change works.
---

# Verify Totem Range in the simulator

The script is `scripts/sim.ps1` (PowerShell). It finds the simulator through `-Sim`, `$env:WOW_SIM`, then `WOW_SIM=` in `.env` at the repo root. If none is set, stop and ask the user for the path to the Forever build's `wow-sim.exe`. Each run takes about 30 seconds.

## 1. Tests

```powershell
.\scripts\sim.ps1 test
```

Exit 0 means every test passed and `TotemRange.lua` raised no Lua error. On failure the output names the failed test and its assertion, or lists `TotemRange.lua:<line>: <message>`. Errors from `Blizzard_*` addons (SocialToast, ScriptErrors) come from the simulator and are not ours.

## 2. Look at it

```powershell
.\scripts\sim.ps1 screenshot -Crop bar -Output .sim\bar.png
```

Then open `.sim\bar.png` with the Read tool and check it with your own eyes. The scene comes from `scripts/sim-demo.lua`: a shaman with Searing, Healing Stream, Strength of Earth and Mana Spring Totem in slots 1 to 4. The simulator does not know all of these spell IDs, and in the first render only slot 2 showed an icon.

Expected: not defined yet. Write down what the dots should look like here once the addon draws them.

Use `.\scripts\sim.ps1 screenshot` with no `-Crop` for the full 1600x1200 UI (`.sim\screenshot.png`), when you need the bars around the main one.

To check another case, change `scripts/sim-demo.lua` and render again. `A_Admin` calls available: `SetPlayerPower(cur, max, type)`, `SetActionSlot(slot, spellId)`, `ClearActionSlot(slot)`, `FireEvent(name, ...)`, `SetInCombat(bool)`. Put the demo back unless the user wants the new scene kept, and update the expected result above if they keep it.

## 3. Report

Say which of the two steps ran and what you saw: the test summary line, and what you read off the image. If a step could not run, say so. Do not report the change as working from the tests alone when it changes what is drawn.

## Limits

`.\scripts\sim.ps1 gui` opens a live window for the user. You cannot see that window, so use the screenshot.
