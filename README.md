# Totem Range

A World of Warcraft: Forever addon for shamans. It will put a dot on each totem's action button that shows whether you and your party members are getting that totem's aura.

Not implemented yet. This repo holds the addon skeleton, the type check and the simulator scripts.

## Install

Copy this folder into `World of Warcraft\_forever_\Interface\AddOns\TotemRange` and `/reload`.

## Type check

`.\scripts\check.ps1` checks `TotemRange.lua` with [lua-language-server](https://github.com/LuaLS/lua-language-server) against [Ketho's WoW API annotations](https://github.com/Ketho/vscode-wow-api). The first run downloads both, at the versions pinned in the script, into `.tools/` (gitignored). It fails on unknown globals and on calls with missing, extra or wrongly typed arguments. The annotations follow the retail API, which Forever shares for the most part.

Editors that use lua-language-server pick up the same settings from `.luarc.json` once the script has run.

To run it before every commit that touches a `.lua` file or `.luarc.json`, turn on the repo's hooks once per clone:

```
git config core.hooksPath .githooks
```

The hook checks the files on disk, not only what is staged.

## Verify in the simulator

Totem Range is checked in [wow-ui-sim](https://github.com/Osso/wow-ui-sim). Download its Forever build (`wow-ui-sim-<version>-forever-windows-x86_64.zip` from the releases page), unzip it, and point `WOW_SIM` at `wow-sim.exe` in a `.env` file at the repo root (gitignored):

```
WOW_SIM=C:\path\to\wow-ui-sim-forever\wow-sim.exe
```

`$env:WOW_SIM` and `-Sim` override the file.

Then, from this folder:

| Command | What it does |
| --- | --- |
| `.\scripts\sim.ps1 test` | Runs `tests/*.lua` headless. Fails on a failed test or on any Lua error raised in `TotemRange.lua`, which the simulator's test runner alone does not count as a failure. |
| `.\scripts\sim.ps1 gui` | Opens the simulator window with Totem Range loaded and [scripts/sim-demo.lua](scripts/sim-demo.lua) applied: a shaman with four totems in slots 1 to 4. |
| `.\scripts\sim.ps1 screenshot` | Renders that scene headless to `.sim/screenshot.png` (`-Output` to change it, `-Crop bar` for just the main action bar). |

`-Class` picks another class (default Shaman); `-Sim` overrides `WOW_SIM`. The script links this folder into a temp addons root as `TotemRange`, so the checkout can have any name.

Claude Code sessions in this repo have a `sim-verify` skill ([.claude/skills/sim-verify](.claude/skills/sim-verify/SKILL.md)). It runs the tests, renders the action bar, and has Claude look at the image.
