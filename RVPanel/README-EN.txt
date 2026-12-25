RVPanel v1.0.0   /   RV There Yet?   /   Despical
https://despical.dev

ENGLISH

Press Insert while playing. Select Panel settings > Language to switch between English and Turkish. Changes are saved automatically. Fresh installs start in English. Older configurations without a language setting start in Turkish.

INSTALL OR UPDATE
1. Close the game. Install UE4SS separately for RV There Yet? on Windows. The development installation uses UE4SS 4.0.0 Experimental (35126df9) and Unreal Engine 5.6. Compatibility with other builds has not been verified.
2. Open Ride\Binaries\Win64\ue4ss\Mods under the game directory. If upgrading, move the previous RVPanel folder outside Mods before installing the new one. Do the same for older standalone RVFullRepair, RVReal4x4, RVEngineControl, RVCamera, RVAutomatic, RVTurbo and RVPlayerGuard folders if present. Keep UE4SS and its shared helpers.
3. Extract the RVPanel folder directly into Mods. Check that Mods\RVPanel\Scripts\main.lua and Mods\RVPanel\enabled.txt exist. Avoid nesting RVPanel twice.
4. Launch the game and enter a session. If Insert does nothing, check your previous menu binding and search ue4ss\UE4SS.log for [RVPanel] Ready. Avoid running other mods that control the same inputs or vehicle systems.

DEFAULT CONTROLS
Insert    Open or close the panel. Esc cancels a pending action or closes the menu.
F6        Repair the current or nearest RV. Enable leveling separately.
F5        Toggle RV damage protection.
F7        Cycle Auto, 4x4 and Stock. Auto responds to rear slip at low speed.
F8        Start or stop the engine, including from nearby. A manual stop blocks W auto-start until you use the ignition key again by default.
B         Switch camera while driving. Scroll back to enter third person and zoom in to return.
W / S     Drive forward / brake and reverse. Automatic parking engages after 0.2 seconds at rest with Space held or 0.7 seconds with no drive input.
M         Toggle turbo. Left Shift provides boost while held. Choose either control or both in Turbo.
F4        Toggle player invincibility.

TIME AND WEATHER
In the Time tab, choose Sunny, Cloudy, Rainy or Foggy. Drag Rain intensity to select Rainy and adjust precipitation from 0 to 100%. At 0% rain stops but clouds remain. Choose Game in the Weather row to release the override without changing the clock. Requires a map with Ultra Dynamic Weather.
Drag Custom time in ten-minute steps or use the arrows to change one minute at a time. Day, noon, twilight and night have separate brightness controls. Night starts at 55%. Set all four to 100% for original lighting. These sliders also apply to the game clock.
Select Game to restore the original sky clock. Day, Noon and Night set 09:00, 12:00 and 22:00. Day cycle runs continuously from the selected time. A full day takes 30 minutes by default, adjustable from 5 to 120 minutes. Turn the cycle off to return to the preset. The clock indicator is optional. Availability depends on the map and session.

Scroll down in each tab for its indicator and reset button. Use Move to drag the label, then release to save. Right-click cancels. Enter saves a label and Ctrl+A selects its text. Reset all settings keeps the current language.

LIMITS AND REMOVAL
Repair, protection and remote ignition require solo play or host authority. Client behavior can differ. Camera and HUD settings are local. Use with the host's agreement. The mod changes gameplay. Removing it does not undo repairs already saved by the game.
Close the game and remove only Mods\RVPanel. To discard preferences, also remove %LOCALAPPDATA%\Ride\Saved\RVPanel.ini. Keep that file to retain settings for updates.

Version 1.0.0   /   Initial bilingual release
