# Diablo IV Tool

Diablo IV tool, 2026. Sample settings on this page: Build Planner, Nightmare Route, Paragon Notes.

`diablo-iv` `diablo` `rpg` `open-world` `gaming` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki` `tutorial`

<p align="center"><a href="https://github.com/janlynelle936/diablo-iv-tool/releases/latest"><img alt="Download — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=download&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/janlynelle936/diablo-iv-tool/releases/latest">Releases</a> to download the latest pack. Archive password: <code>github</code>.
</p>

![Diablo IV preview](preview.png)

*Preview · Diablo IV · 2026*


> Diablo IV on Windows, macOS and Linux, 2026. Notes, presets and a short guide.

One link on the page: the Download button at the top. Mark 5npt.

The rest of the page is **Build Planner**, **Nightmare Route**, **Paragon Notes**, a short disclaimer and the samples.


## Disclaimer

| | |
|---|---|
| Unofficial | The Diablo IV notes are unofficial. The publisher has no hand in this text. |
| Text only | The page is writing and sample settings. Nothing here is a setup file. |
| No accounts | This write-up never asks you to sign in. Account data is not collected. |
| Rules | Diablo IV has its own rules, and this page does not replace them. Both the game and the host can set limits. |
| Examples | Numbers in the tables are samples. They only show how the note is laid out. |


## Functions

Functions for Diablo IV: Build Planner, Nightmare Route, Paragon Notes.

| Function | Note |
|---|---|
| **Build Planner** | Skill and aspect checklist. |
| **Nightmare Route** | Nightmare dungeon tier list. |
| **Paragon Notes** | Paragon board checklist. |

<details>
<summary><strong>Build Planner</strong></summary>

Skill and aspect checklist.

</details>

<details>
<summary><strong>Nightmare Route</strong></summary>

Nightmare dungeon tier list.

</details>

<details>
<summary><strong>Paragon Notes</strong></summary>

Paragon board checklist.

</details>

The Diablo IV Tool is a notes and planning companion for players who want their Sanctuary sessions organized. This Tool is built around text and example settings only, and it is kept updated for 2026 across Windows, macOS, and Linux.

## Build Planner

The Build Planner in this Diablo IV Tool gives you a place to write down skill choices, gear priorities, and rotation ideas for each class.

As an example setting, a planner entry could list a Barbarian build with a core skill emphasis and a short note on which aspects to chase.

The Build Planner stays text-based, so you can keep several Diablo IV build drafts side by side and compare them before committing.

## Nightmare Route

Nightmare Route is the Diablo IV Tool section for mapping out dungeon runs and sigil preferences. Example settings might record a route order, a preferred dungeon tier, and a reminder about affixes to avoid.

Nightmare Route keeps your Diablo IV planning in plain notes, updated for 2026, so you can adjust a route on Windows, macOS, or Linux without any extra software.

## Paragon Notes

Paragon Notes lets you sketch board layouts and glyph plans for Diablo IV characters in written form. An example setting is a note that lists a starting board, a glyph target, and the order you intend to unlock nodes.

Paragon Notes is part of the same Tool and remains a text companion, updated in 2026 and usable on Windows, macOS, and Linux.

## Platform and Updates

The Diablo IV Tool is documentation-style content only. It runs as notes on Windows, macOS, and Linux, and the example settings are refreshed for 2026.

Every section, from Build Planner to Nightmare Route to Paragon Notes, is written for Diablo IV players who prefer planning on paper or in a text file.

## Search words around Diablo IV

The page stays on Diablo IV even when the query is short.

- Diablo IV notes
- Diablo IV updated 2026

What the words point at: Build Planner, Nightmare Route, Paragon Notes.

## Code and configs

### Profile

```json
{
  "repo": "diablo-iv-tool",
  "build": "2mwu-8de477",
  "channel": "stable",
  "game": "Diablo IV",
  "overlay": {
    "hotkey": "Home",
    "scale": 1.10,
    "opacity": 0.88,
    "tick_ms": 37
  },
  "modules": {
    "build_planner": {"enabled": true, "weight": 6},
    "nightmare_route": {"enabled": true, "weight": 2},
    "paragon_notes": {"enabled": false, "weight": 4},
    "map_radar": {"enabled": true, "weight": 9}
  },
  "local_api": "http://127.0.0.1:47667/status"
}
```

### Notes

```python
# configs/load_profile.py  — build 2mwu-8de477
import json
from pathlib import Path

PROFILE = Path("configs") / "diablo-iv-tool.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"build_planner", "nightmare_route", "paragon_notes"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("Diablo IV stable", profile.get("build", "2mwu-8de477"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; diablo-iv-tool.ini  — do not commit local overrides
[overlay]
hotkey=Home
scale=1.10
opacity=0.88
tick_ms=37

[safety]
read_only=true
writes_game_files=false
client_version_pin=2.16.1

[notes]
build=2mwu-8de477
genre=arpg
```

### Layout

```text
diablo-iv-tool/
  LICENCE.md
  configs/
    diablo-iv-tool.json
    diablo-iv-tool.ini
  notes/
    zyvdj-patch.txt
```

### Changelog

- `1d80ac5` retune overlay tick — Map Radar
- `2f2bedb` rename preset slots — Paragon Notes
- `88048c9` retune overlay tick — Paragon Notes
- `b971dfd` document the local status endpoint — Nightmare Route
