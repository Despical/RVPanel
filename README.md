<h1 align="center">RVPanel</h1>

<p align="center">
  <a href="https://github.com/Despical/RVPanel/actions/workflows/check.yml"><img alt="Tests" src="https://github.com/Despical/RVPanel/actions/workflows/check.yml/badge.svg"></a>
  <a href="LICENSE"><img alt="GPL v3" src="https://img.shields.io/badge/license-GPLv3-147366"></a>
  <a href="https://docs.despical.dev/rvpanel/"><img alt="Documentation" src="https://img.shields.io/badge/docs-RVPanel-e68b20"></a>
  <a href="https://github.com/UE4SS-RE/RE-UE4SS/releases"><img alt="UE4SS" src="https://img.shields.io/badge/UE4SS-Lua-32495c"></a>
  <img alt="English and Turkish" src="https://img.shields.io/badge/languages-EN%20%2F%20TR-475569">
</p>

![RVPanel by Despical](media/cover.png)

**RVPanel** brings eight tools to **RV There Yet?** in one mouse-driven menu. Press **Insert** to level a tipped RV, tune a downshift or set up a rainy sunset.

[Installation guide](https://docs.despical.dev/rvpanel/getting-started/) · [Feature guides](https://docs.despical.dev/rvpanel/) · [Report an issue](https://github.com/Despical/RVPanel/issues/new/choose)

## Install

1. Close the game and install [UE4SS](https://github.com/UE4SS-RE/RE-UE4SS/releases) for RV There Yet? on Windows.
2. [Download the source ZIP](https://github.com/Despical/RVPanel/archive/refs/heads/main.zip). Open the outer folder and copy the inner **RVPanel** folder to `Ride\Binaries\Win64\ue4ss\Mods`.
3. Check for `Mods\RVPanel\enabled.txt` and `Mods\RVPanel\Scripts\main.lua`. Start a session and press **Insert**.

Upgrading from separate mods? Move the old feature folders out of Mods first. [English instructions](RVPanel/README-EN.txt) · [Turkish instructions](RVPanel/README-TR.txt)

## Default controls

| Feature | Keys | What you can do |
| --- | --- | --- |
| [Repair & guard](https://docs.despical.dev/rvpanel/repair/) | F6 / F5 | Repair selected parts, level the RV or prevent new damage. |
| [Drivetrain](https://docs.despical.dev/rvpanel/drivetrain/) | F7 | Cycle between slip detection, 4x4 and stock drive. |
| [Engine](https://docs.despical.dev/rvpanel/engine/) | F8 | Start or stop the engine from the seat or nearby. |
| [Camera](https://docs.despical.dev/rvpanel/camera/) | B / wheel | Switch views and adjust zoom. |
| [Transmission](https://docs.despical.dev/rvpanel/transmission/) | W / S / Space | Drive, reverse and park automatically. |
| [Turbo](https://docs.despical.dev/rvpanel/turbo/) | M / Left Shift | Toggle continuous boost or hold for a burst. |
| [Player](https://docs.despical.dev/rvpanel/player/) | F4 | Toggle personal damage protection. |
| [Time & weather](https://docs.despical.dev/rvpanel/time/) | Insert → Time | Set the clock, day length, brightness and rain intensity. |

## In the game

| Repair & guard | Time & weather |
| --- | --- |
| [![Repair settings](media/repair.jpg)](media/repair.jpg) | [![Time and weather settings](media/time.jpg)](media/time.jpg) |

Select **Panel settings → Language** to switch between English and Turkish. Scroll down in a feature tab to change its indicator text, color, size and position. Settings persist in `%LOCALAPPDATA%\Ride\Saved\RVPanel.ini`. Remove the mod folder to uninstall.

## Compatibility

Development used Windows, Unreal Engine 5.6 and UE4SS 4.0.0 Experimental (35126df9). Other builds may behave differently. Repairs, protection and remote ignition require solo play or host authority. Weather controls depend on map support. Coordinate with the host before using gameplay changes in co-op.

## Development and license

See [Contributing](CONTRIBUTING.md) for tests and packaging. RVPanel source code is licensed under [GPL-3.0-only](LICENSE). The game, its assets and UE4SS belong to their respective owners. This is an independent community mod.

[Despical](https://despical.dev/) · [Sponsor development](https://github.com/sponsors/Despical)
