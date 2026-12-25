# Contributing

Open a [bug report or feature request](https://github.com/Despical/RVPanel/issues/new/choose) with a specific scenario. Keep patches focused, update Turkish and English together, and preserve existing configuration keys.

Use Python 3.12 with `python -m pip install lupa==2.9`, then run `python tests/smoke.py`. This runs Lua against mock UE4SS objects. For game changes, describe the Windows build and session role you tested in. Never commit local game files, player saves, private logs or third-party binaries.

Run `python package.py` to create `dist/RVPanel.zip`. Extract it under the UE4SS Mods folder. The mod source ships in the archive.
