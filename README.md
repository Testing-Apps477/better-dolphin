# Dolphin with Ishiiruka-style texture pack effects

Current Dolphin plus a small set of changes, kept as patches in `patches/`.

- **Build:** GitHub builds a Windows version whenever the patches change. Download the zip from **Releases**, extract it and run `Dolphin.exe`.
- **Dolphin updates:** every Monday, GitHub checks for a new Dolphin release, applies the patches to it and publishes a new build. If Dolphin changed the same code, the run fails and the patches need a fix. To check right away, use *Actions > Build Dolphin > Run workflow*.

## Using it

In *Graphics > Advanced*, turn on **Load Custom Textures** and **Load Material Maps**. *Shader Compilation* on the *General* tab must not be set to *Exclusive Ubershaders*.

Options in `GFX.ini`, section `[Settings]`:

- `HiresMaterialMapsSpecular`: strength of the highlights in percent (100)
- `HiresMaterialMapsFlipY`: `True` if bumps look like dents (False)

Dolphin is licensed under the GPL, version 2 or later, and so are these patches. Texture packs are not included.
