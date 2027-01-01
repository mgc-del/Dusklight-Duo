<img src="Icon.png" width="88" alt="">

# Twilight Princess for iPhone Duo

**Unofficial · iOS 14+ · ARM64 · Beta 1**

This iOS build of Dusklight brings dual-screen play to The Legend of Zelda: Twilight Princess on iPhone Duo. Download the unsigned IPA, sign it for your device and load your own supported GameCube disc dump.

In portrait, gameplay and the touch dashboard each take up half the display. Tap through Items, Map and Collection, swap the screens, or turn the phone sideways for full-screen gameplay.

<p align="center">
  <a href="Gameplay.png"><img src="Gameplay.png" width="80%" alt="Landscape gameplay on the Duo"></a><br>
  <a href="Portrait.png"><img src="Portrait.png" width="32%" alt="Portrait dual-screen layout on the Duo"></a>
  <a href="Swapped.png"><img src="Swapped.png" width="32%" alt="Portrait with screen order reversed"></a>
  <a href="WiiU.png"><img src="WiiU.png" width="32%" alt="Wii U Style with health and button prompts on the lower screen"></a>
</p>

*Duo development build. Below the landscape view, compare 3DS Style, swapped screens and Wii U Style from left to right.*

## Install on your device

**[Download unsigned IPA](https://github.com/mgc-del/Dusklight-Duo/releases/download/v0.1.0-beta.1/Dusklight-Duo-v0.1.0-beta.1-unsigned.ipa)** · [SHA-256 checksum](https://github.com/mgc-del/Dusklight-Duo/releases/download/v0.1.0-beta.1/SHA256SUMS.txt)

Sign the IPA before sideloading. Back up existing saves first. The packaged IPA passed static checks and temporary signing, but a fresh install has not been tested. Early gameplay testing used a development build.

For a local build, follow [BUILD.md](BUILD.md). The Home Screen label is **Twilight Princess**.

1. Sign and sideload the IPA.
2. Put a supported Twilight Princess **GameCube** disc dump you own in Files. Select it in Dusklight’s startup interface.
3. Load a save and rotate upright. Open **Settings → Gameplay → Dual Screen HUD** to choose Wii U Style or 3DS Style.

Use your own signing setup. [Back up before updating](UPDATING.md).

## Two ways to play

| Control | Effect |
| --- | --- |
| Wii U Style | Moves more of the HUD to the dashboard |
| 3DS Style | Keeps core HUD elements on the game screen |
| Swap Screens | Puts the dashboard above gameplay in portrait |
| Map and Items | Pan and pinch the map or drag inventory items to an equip slot |

The public package omits the optional randomizer, cosmetics and Luau modules. No disc image, custom texture pack or save is included. The fork’s Android-specific guide browser is outside the scope of this port.

## Beta coverage

The development build was tried in early gameplay on one device. Fresh-device setup, later areas, long sessions and thermal behavior still need testing. [Report a problem](REPORTING.md).

## Source and credits

[Twilit Realm](https://github.com/TwilitRealm/dusklight) developed Dusklight. [igawa6](https://github.com/igawa6/dusklight/tree/edaf1f405ee8477d2074c36a3fbf0a32aade75c0) created the dual-screen fork, its dashboard and its [Aurora changes](https://github.com/igawa6/aurora/tree/d5d8939c367ef709d1b023d915ea2fc929be42bc). Aurora originates with [Luke Street and contributors](https://github.com/encounter/aurora). The Duo patches add single-display iOS composition, rotation, touch routing and live screen swapping. [Aurora license](LICENSE-Aurora).

Run `bash prepare.sh` to fetch the pinned 2.0.3 / DS 3.0.3 source and apply both patches. See [BUILD.md](BUILD.md).

The upstream game port uses [CC0](LICENSE). See the separate dependency license and [third-party notices](THIRD_PARTY.txt). This is an independent community project. Nintendo and the upstream teams do not sponsor or maintain this release.

Game imagery and names belong to their respective owners. The code license does not grant rights to the artwork.

## More Zelda projects for iPhone Duo

[Wind Waker HD](https://github.com/mgc-del/WindWakerHD-Duo) · [Majora's Mask](https://github.com/mgc-del/2Ship-Duo)
