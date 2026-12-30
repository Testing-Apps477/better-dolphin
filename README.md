# Dolphin with Ishiiruka-style texture pack effects

Current Dolphin plus a small set of changes, kept as patches in `patches/`.

- **Build:** GitHub builds a Windows version whenever the patches change and publishes it under **Releases**. Download the zip once, extract it and run `Dolphin.exe`.
- **Updating:** in Dolphin, use *Help > Check for Updates*. It downloads the newest build from Releases, installs it and restarts Dolphin. The same button is in *Settings > General*. Your settings, saves and texture packs are kept. If another Dolphin window is still open, the updater asks you to close it first.
- **Official Dolphin releases:** *Help > Check for Official Dolphin Release* only tells you whether there is one that this version doesn't include yet. It never installs it, because that would replace this version.

## Adding a new official release

`DOLPHIN_VERSION` holds the official release that the patches go on top of. Change it in a pull request. GitHub then applies the patches, builds and runs the tests. If Dolphin changed the same code, the run stops and lists the files, and the patches need a fix. Merging publishes the build, which *Check for Updates* then finds.

## Using it

Material maps can be smaller than their texture, as long as the size is exactly half of it, a quarter and so on, and the format is the same.

In *Graphics > Advanced*, turn on **Load Custom Textures** and **Load Material Maps**. *Shader Compilation* on the *General* tab must not be set to *Exclusive Ubershaders*.

In *Graphics > Enhancements*, under **Scene Effects**, turn on the effects that you want. At 100 %, **Surface Shine**, **Bloom**, **Vibrance** and **Vignette** use the same numbers as the settings that HenrikoMagnifico's packs come with for Ishiiruka, and **Sun Rays** come close to them. Those settings leave **Tone Mapping** off. If parts of a game are missing the effects, set *Apply* to *At the End of the Frame*. All of this can also be set for one game in its *Properties*.

If the colors of a game are too strong or too bright, lower **Color Intensity** or **Brightness** under **Picture** on the same page, or in *Graphics* in the quick menu, where they only change that game. 100 % is the normal look. They change the whole picture, including menus and text, but not screenshots.

At a high internal resolution, the glow and blur of *Super Mario Galaxy* 1 and 2 would show shifted copies of the picture, so these are smoothed. Other games can use this too, with `EFBNativeBlur = True` under `[Video_Hacks]` in the settings file of the game.

### Hotkeys

**Hotkeys:** every controller has its own hotkeys, and they all work without switching. In *Options > Hotkey Settings*, select a controller under *Device* to see or change them, or use *Hotkeys for This Device* in the window of a controller. The hotkeys of a controller only work while you hold its **Hold to Enable** button, if one is set. A hotkey that is itself a combination, such as L3 + R3, works without it. The game ignores that controller in the meantime. *Default* gives a gamepad this layout, with Back (Select) as the button to hold:

| Hold Back and press | |
|---|---|
| Start | Stop the game |
| Y (top button) | Quick menu |
| A (bottom button) | Pause |
| X (left button) | Screenshot |
| R trigger | Fast forward on / off |
| R / L shoulder button | Save / load the selected slot |
| D-pad left / right | Select the previous / next slot |
| B (right button) | Show or hide the guide |
| D-pad up / down | Next page of the guide / scroll it |
| L trigger | Hints and spoilers of the guide |

A Wii Remote uses − as the button to hold, then + to stop, HOME for the quick menu, A to pause, B to turn fast forward on or off, 2 to save and 1 to load.

Fast forward is the hotkey *Disable Emulation Speed Limit*. In official Dolphin, it only works while you hold it. Here, one press turns it on and the next one off, in GameCube and Wii games. It is off again when you start a game.

### Quick menu

*Open Quick Menu* in the hotkeys pauses the game and shows a menu over it: hold Back and press Y (the top button) on a gamepad, − and HOME on a Wii Remote, or press Ctrl+M on a keyboard. Move with the D-pad or stick, A selects and B goes back. The arrow keys, Enter and Escape work too. It uses the buttons that are set for the game's emulated controllers, so it can't be used with a Wii Remote that is set to *Real Wii Remote*.

*Cheats* turns the game's cheats on and off while you play. Add them first in *Properties* of the game, and turn on *Enable Cheats* in *Config > General*. Changes start when you resume. A cheat that shows *Off after restart* keeps running until you close the game, because stopping it earlier could crash the game. Other cheats may also need a restart to show a change, which can't be detected.

X marks a cheat as a favorite, which keeps it at the top. Y picks a cheat up, up and down move it, and Y puts it down (− and + on a Wii Remote). In Dolphin's own cheat lists (*Tools > Cheats Manager*, or *Properties* of a game), drag cheats to move them and use *Add to Favorites*. Both places show the same order. AR and Gecko codes are separate lists, so a cheat only moves among those of its type.

Start hides a cheat in the quick menu (HOME on a Wii Remote, H on a keyboard). For cheats that you added yourself, it lets you choose between hiding and removing for good. Hiding doesn't turn a cheat off, and Dolphin's own lists still show it. *Hidden Cheats* at the end of the list shows them again.

*Load Cheat File* reads `.ini`, `.txt`, `.cht` and `.gct` files. In the quick menu it shows your Downloads, Desktop and Documents folders, Dolphin's own `Cheats` folder and your drives. A opens a folder or file, B goes up a folder, and next time it starts in the folder you used last. Dolphin's own cheat lists have a button to choose a file too. The cheats are added to those of the game, or replace them. Replacing first saves a copy in `Cheats/Backup`, which can be loaded the same way. New cheats start turned off. Text files that don't name their type are read as Gecko codes, except in the *AR Codes* list.

It saves and loads states, shows the screenshot of the selected slot, and changes graphics, sound and speed, and has the list of achievements. Changes to graphics show when the game continues. They are saved for that game only, like the ones in its *Properties*, and *Use General Settings* removes them again. It isn't available during NetPlay.

The menu opens where you closed it, on the same page and row, for as long as the game runs. Closing the game or starting another one goes back to the first page.

### Save states

When a game starts, the slot with its most recent save state is selected, so *Load State* loads that one. It isn't loaded on its own. Without any save states, slot 1 is selected.

Each game has 999 save state slots. Existing save states keep working. Every state saved to a slot gets a small screenshot, a `.png` file next to it in the `StateSaves` folder, which is shown when you select the slot with a hotkey. The hotkeys go through all slots and then start over. Going back from slot 1 goes to the last used slot. *Emulation > Select State Slot > Select Other Slot* goes to any slot.

*Emulation > Empty Save State Slots* shows how much space the save states of the selected or running game take up, and deletes them after asking. It's also in the menu that opens when you right-click a game. Saves made inside the game are not touched.

Save states keep working when this version is updated, as long as it stays on the same official release (`DOLPHIN_VERSION`). A newer official release can make them unusable, because Dolphin itself changes their format. Patches must not add anything to save states.

### Achievements

*Achievements* in the quick menu lists the achievements of the game over the paused game, with the badge, points, progress and date of each. *Open Achievements* in the hotkeys opens the list directly, on a keyboard with Alt+A, and closes it again. A gamepad has no button for it until you choose one in the hotkeys.

In the list, left and right switch between the sets of a game that has subsets, Y jumps to the next group (*Almost there*, *Locked* and *Unlocked*), A shows the full description, X opens the settings, and B goes back.

Sign in under *Tools > Achievements* before you start a game. Dolphin's own window for achievements, which that menu item still opens, has the same look and also lists the leaderboards. Without a game, and during NetPlay, the hotkey opens that window, because the quick menu isn't available then.

*Settings* in the list, or *Tools > Achievements > Notifications*, set how achievements show up in the game:

- **Achievement Unlocked:** a popup with the badge, name, description and points. Position, size, opacity, duration and color can be changed.
- **Set Completed:** a large card for finishing all achievements of a set, with your points and time played. It also appears for subsets. A, B, X or Y closes it early.
- **Sounds:** both have their own sound and volume. In the list's settings, choose from the MP3 and WAV files in the `Load/Sounds` folder of Dolphin's user folder. *Choose MP3 or WAV* in Dolphin's window takes a file from anywhere, and plays it from where it is, so don't move it. The first 20 seconds are played.
- **Trackers:** at the bottom right, the badge of an achievement that is being tracked flashes with its name, then only the badge stays until the attempt ends. Achievements that count something show their progress for a moment. Only achievements that their author marked as a challenge, or that count something, tell Dolphin that they are being tracked.
- **Sign-In and Game Messages:** a popup when a game starts, with what you have earned in it, and when the connection to RetroAchievements is lost or back.

- **Leaderboards:** the live time or score shows at the bottom right, and a popup says when an attempt starts, fails or is submitted.

*Export Achievement Rules* saves what each achievement and leaderboard of the running game checks as a file, for example to find out if one that you missed can still be earned. It is on the first page of the quick menu, and in *Tools > Achievements > Progress*. The file is named after the game and goes to `Achievement Rules` in Dolphin's user folder. The condition is in `MemAddr`, in the notation of RetroAchievements. The file only has what RetroAchievements sent when the game started, for the game and its subsets, and nothing about your account. Exporting doesn't unlock anything.

To try your changes, use *Show a Sample Popup*, *Show the Set Complete Popup* and *Show Sample Trackers* in Dolphin's window. They don't need a game: without one, the samples show over Dolphin's window, with their sounds. In the list's settings, the previews show over the menu.

### Guide

Some games have a guide to their achievements.

*Super Mario Sunshine* has one for its 148 achievements, which shows in a corner of the game and looks like the game's own Guide Book. It follows what you do in the game and has four pages:

1. What you can do now, in this episode or area
2. What you have collected in the area, what is left there, and what its other episodes are needed for
3. The achievements that can be missed
4. A map of the Blue Coins near you. A pale one has to be uncovered first.

*Super Mario Galaxy* has one for its 160 achievements, in the style of the game's star map. Its pages are:

1. What you can do now, in this mission or galaxy
2. The stars of the galaxy, and what its other missions are needed for
3. The comets that are in orbit, and how much the Hungry Lumas have eaten
4. The star map of a dome. Scroll to see the next dome. Galaxies that you haven't been to show as a question mark. In missions with Purple Coins, this page is a coin finder instead: it looks down on the planet from above you, and small, pale coins are on the other side.

On a keyboard, Ctrl+G shows or hides it, Ctrl+N turns the page, Ctrl+J scrolls, and Ctrl+H shows hints and story spoilers. For a gamepad, see *Hotkeys* above. All of them can be changed under *General* in the hotkeys. *Guide* in the quick menu has the same functions, and sets the corner, size and opacity.

When you arrive somewhere with an achievement that you could miss there, a warning shows for a moment, even if the guide is hidden. What you have earned is only known while you are signed in to RetroAchievements.

**On a second display:** turn on *Use a Second Display* in *Guide* in the quick menu. While a display is connected that the game isn't on, the guide fills it, and moves back into the game when that display is gone. Warnings, popups and trackers stay with the game. It has a map of the game with what you have earned in each area. In *Super Mario Galaxy*, there is one for each dome, and you switch between them below the map. Tap an area or a galaxy to see its achievements, and tap an achievement for its hint. The game keeps getting your controller's input while you do. With several displays, it uses the one that was connected last, or the one you choose.

For a tablet that streams from this PC with Apollo and Artemis, use Apollo's virtual display, and set Windows to *Extend* (Windows key + P), not *Duplicate*. If the virtual display becomes the main one, choose your monitor as the main display in the display settings of Windows. Apollo removes the virtual display once the streamed app is quit, so the guide may stay there if you only disconnect. *Use a Second Display* brings it back at any time.

The guides are the files in `Sys/Guides`: a `.json` file with the texts and colors of each game, and a directory with its pictures. The pictures were drawn for this guide, and none are from the game. Each game also needs code in Dolphin that reads its progress.

### Settings file

Options in `GFX.ini`, section `[Settings]`:

- `HiresMaterialMapsSpecular`: strength of the highlights in percent (100)
- `HiresMaterialMapsFlipY`: `True` if bumps look like dents (False)

Dolphin is licensed under the GPL, version 2 or later, and so are these patches. Texture packs are not included.
