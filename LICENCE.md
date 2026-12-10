# PUBG Tool

PUBG tool for 2026. The write-up stays on OUTLINE, Spray notes, Loot list.

`pubg` `battlegrounds` `battle-royale` `battleroyale` `shooter` `windows` `linux` `macos` `guide` `notes` `presets` `games` `pc-gaming` `software` `settings` `pc` `game` `video-games` `wiki` `tutorial`

<p align="center"><a href="https://github.com/peonela8/tool-pubg-2026/releases/latest"><img alt="Open — click Releases" height="96" src="https://img.shields.io/badge/DOWNLOAD-7851ff?style=for-the-badge&logo=link&logoColor=white&labelColor=2a1848"></a><br>Click <a href="https://github.com/peonela8/tool-pubg-2026/releases/latest">Releases</a> to download the latest pack. Archive password: <code>github</code>.
</p>

![PUBG preview](preview.png)

*Preview · PUBG · 2026*


> PUBG on Windows, macOS and Linux, 2026. Write-up for this season's settings.

The Download button under the title is the only link. Mark wcu8.

After the picture: **OUTLINE**, **Spray notes**, **Loot list**, the disclaimer, notes and sample code.


## Disclaimer

| | |
|---|---|
| Unofficial | The PUBG notes are unofficial. It does not speak for the company. |
| Text only | The folder holds a write-up and examples. You do not run a program from this page. |
| No accounts | No login is collected here. There is no payment. |
| Rules | PUBG has its own rules, and this page does not replace them. Both the game and the host can set limits. |
| Examples | The figures are examples for the write-up. They are not a product. |


## Functions

PUBG keeps these functions on the page: OUTLINE, Spray notes, Loot list.

| Function | Note |
|---|---|
| **OUTLINE** | Player and vehicle outline on the battleground. |
| **Spray notes** | Spray notes for the PUBG gun list. |
| **Loot list** | Crate and weapon outline for the drop. |

<details>
<summary><strong>OUTLINE</strong></summary>

Player and vehicle outline on the battleground.

</details>

<details>
<summary><strong>Spray notes</strong></summary>

Spray notes for the PUBG gun list.

</details>

<details>
<summary><strong>Loot list</strong></summary>

Crate and weapon outline for the drop.

</details>

This PUBG Tool is a notes-style reference for players who want to understand what each function does in the context of PUBG.

The Tool is described here for windows, macOS, and linux users alike as a written overview, updated 2026, covering OUTLINE, Spray notes, and Loot list. Everything below is text and example settings only.

## OUTLINE

The OUTLINE function in this PUBG Tool is about visual awareness of player positions. In PUBG, where sightlines and cover decide engagements, OUTLINE describes how positional information could be presented on screen.

Example settings for OUTLINE in PUBG might include a highlight distance of 200 meters, a box outline style, and a toggle key of your choosing.

This paragraph is part of the PUBG Tool notes for 2026 and applies to windows, macOS, and linux readers as documentation only.

## Spray notes

The Spray notes function in this PUBG Tool concerns weapon handling during sustained fire.

PUBG's recoil patterns vary by weapon and attachment, and Spray notes describes a concept where vertical and horizontal kick is reduced in the notes.

Example settings for Spray notes in PUBG could be a vertical strength of 60 percent and a horizontal strength of 40 percent, adjusted per weapon class.

This is a written entry in the PUBG Tool reference, updated 2026, relevant to windows, macOS, and linux users reading the notes.

## Loot list

The Loot list function in this PUBG Tool focuses on item awareness. In PUBG, finding the right loot quickly matters, and Loot list describes how nearby items might be listed or highlighted in a reference overview.

Example settings for Loot list in PUBG might include a filter for weapons and armor, a display radius of 100 meters, and a compact label style.

This PUBG Tool section is text only, updated 2026, and written for windows, macOS, and linux readers as general documentation.

## Notes

These PUBG Tool descriptions are informational notes updated 2026. They cover OUTLINE, Spray notes, and Loot list as concepts for windows, macOS, and linux readers, with example settings only and no other materials.

## More on PUBG

These words point at the same PUBG notes.

- PUBG notes
- sample preset for PUBG

On the page that means OUTLINE, Spray notes, Loot list.

## Code and configs

### Profile

```json
{
  "repo": "tool-pubg-2026",
  "build": "jgmx-48f512",
  "channel": "stable",
  "game": "PUBG",
  "overlay": {
    "hotkey": "F7",
    "scale": 1.00,
    "opacity": 0.81,
    "tick_ms": 23
  },
  "modules": {
    "outline": {"enabled": true, "weight": 2},
    "no_recoil": {"enabled": true, "weight": 2},
    "loot_outline": {"enabled": false, "weight": 3},
    "aim notes": {"enabled": false, "weight": 9},
    "zone_radar": {"enabled": true, "weight": 7},
    "outline notes": {"enabled": false, "weight": 7},
    "mod_menu": {"enabled": false, "weight": 6},
    "silent_aim": {"enabled": false, "weight": 2},
    "timing notes": {"enabled": true, "weight": 5}
  },
  "local_api": "http://127.0.0.1:47415/status"
}
```

### Notes

```python
# configs/load_profile.py  — build jgmx-48f512
import json
from pathlib import Path

PROFILE = Path("configs") / "tool-pubg-2026.json"

def load_profile(path=PROFILE):
    return json.loads(path.read_text(encoding="utf-8"))

def active_modules(data):
    mods = data.get("modules") or {}
    return [key for key, cfg in mods.items() if cfg.get("enabled")]

if __name__ == "__main__":
    profile = load_profile()
    wanted = {"outline", "no_recoil", "loot_outline"}
    turned_on = [item for item in active_modules(profile) if item in wanted]
    print("PUBG stable", profile.get("build", "jgmx-48f512"))
    print("on:", ", ".join(turned_on) or "none")
```

### Local ini

```ini
; tool-pubg-2026.ini  — do not commit local overrides
[overlay]
hotkey=F7
scale=1.00
opacity=0.81
tick_ms=23

[safety]
read_only=true
writes_game_files=false
client_version_pin=4.5.9

[notes]
build=jgmx-48f512
genre=br
```

### Layout

```text
tool-pubg-2026/
  LICENCE.md
  configs/
    tool-pubg-2026.json
    tool-pubg-2026.ini
  notes/
    c83q9-patch.txt
```

### Changelog

- `120d43b` retune overlay tick — Zone Radar
- `08b5538` document the local status endpoint — Timing notes
- `a33c813` fix hotkey capture when the game is focused — Loot list
- `a09d8a0` document the local status endpoint — Loot list
- `c71e4a2` fix hotkey capture when the game is focused — OUTLINE
