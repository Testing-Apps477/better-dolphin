# Dolphin with Ishiiruka-style texture pack effects

Current Dolphin plus a small set of changes, kept as patches in `patches/`.

- **Build:** GitHub builds a Windows version whenever the patches change and publishes it under **Releases**. Download the zip once, extract it and run `Dolphin.exe`.
- **Updating:** in Dolphin, use *Help > Check for Updates*. It downloads the newest build from Releases, installs it and restarts Dolphin. The same button is in *Settings > General*. Your settings, saves and texture packs are kept.
- **Official Dolphin releases:** *Help > Check for Official Dolphin Release* only tells you whether there is one that this version doesn't include yet. It never installs it, because that would replace this version.

## Adding a new official release

`DOLPHIN_VERSION` holds the official release that the patches go on top of. Change it in a pull request. GitHub then applies the patches, builds and runs the tests. If Dolphin changed the same code, the run stops and lists the files, and the patches need a fix. Merging publishes the build, which *Check for Updates* then finds.

## Using it

Material maps can be smaller than their texture, as long as the size is exactly half of it, a quarter and so on, and the format is the same.

In *Graphics > Advanced*, turn on **Load Custom Textures** and **Load Material Maps**. *Shader Compilation* on the *General* tab must not be set to *Exclusive Ubershaders*.

In *Graphics > Enhancements*, under **Scene Effects**, turn on the effects that you want. At 100 %, **Surface Shine**, **Bloom**, **Vibrance** and **Vignette** use the same numbers as the settings that HenrikoMagnifico's packs come with for Ishiiruka, and **Sun Rays** come close to them. Those settings leave **Tone Mapping** off. If parts of a game are missing the effects, set *Apply* to *At the End of the Frame*. All of this can also be set for one game in its *Properties*.

**Hotkeys:** every controller has its own hotkeys, and they all work without switching. In *Options > Hotkey Settings*, select a controller under *Device* to see or change them, or use *Hotkeys for This Device* in the window of a controller. The hotkeys of a controller only work while you hold its **Hold to Enable** button, if one is set. The game ignores that controller in the meantime. *Default* gives a gamepad this layout, with Back (Select) as the button to hold:

| Hold Back and press | |
|---|---|
| Start | Stop the game |
| A (bottom button) | Pause |
| X (left button) | Screenshot |
| R trigger | Fast forward |
| R / L shoulder button | Save / load the selected slot |
| D-pad left / right | Select the previous / next slot |

A Wii Remote uses − as the button to hold, then + to stop, A to pause, B to fast forward, 2 to save and 1 to load.

Options in `GFX.ini`, section `[Settings]`:

- `HiresMaterialMapsSpecular`: strength of the highlights in percent (100)
- `HiresMaterialMapsFlipY`: `True` if bumps look like dents (False)

Dolphin is licensed under the GPL, version 2 or later, and so are these patches. Texture packs are not included.
