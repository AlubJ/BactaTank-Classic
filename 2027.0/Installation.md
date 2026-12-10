# Installation

## Requirements
- Windows 10 or 11.
- A DirectX 11 compatible graphics card.
- PC versions of the supported games. Console versions are not supported.

?> Linux isn't officially supported, but BactaTank Classic may run through Wine or Proton.

## Installing BactaTank Classic
- Download the [latest release](https://github.com/AlubJ/BactaTank-Classic/releases/latest).
- Extract the tool to its own folder.
- Run `BactaTank Classic.exe`.

### Windows SmartScreen
Windows SmartScreen may warn you when you first run BactaTank Classic. This is because the application isn't signed and not because it's malicious. Click `More info`, then `Run anyway`.

Every release has a SHA-256 hash for the zip. To check your download, run `Get-FileHash "BactaTank-Classic.zip"` in PowerShell and compare the result with the hash on the release page.

### Versioning & Releases
Versions are formatted as `vYYYY.Version.Patch`, for example `v2027.0.17`.
- **YYYY** - the year the version was released.
- **Version** - increases when features are added or removed.
- **Patch** - increases for bug fixes.

There are two kinds of release. Full releases are stable. Pre-releases are beta builds that may have bugs or break.

### Updating
Extract the new version over the old folder. All of your preferences and templates will carry over to the new version.

## Preparing Your Game
Tt Games pack their game files into `.DAT` archives, which need extracting before BactaTank Classic can open them.
 
1. Extract the `.DAT` files with [BrickVault](https://github.com/connorh315/BrickVault), or [QuickBMS](https://aluigi.altervista.org/quickbms.htm) with the [Tt Games script](https://aluigi.altervista.org/bms/ttgames.bms).
2. Copy the rest of the game's original files (everything except the `.DAT` files) into the extracted folder.
3. For Steam versions, use [Steamless](https://github.com/atom0s/Steamless) so the game can run outside Steam.

More detail is on the [PCGamingWiki](https://www.pcgamingwiki.com/wiki/Engine:Nu2#Extracting_game_files).

## Recommended Tools
BactaTank Classic itself is its own tool and does not rely on any other application, however, there are external tools you may want to use, and in some cases, have to use to create mods:
- Image editor capable of exporting DDS (DirectDraw Surface) files:
    - [Paint.NET](https://paint.net/) - Freeware.
    - [GIMP](https://www.gimp.org/) - Free and open source.
    - Photoshop with [NVIDIA Texture Tools for Photoshop](https://developer.nvidia.com/texture-tools-exporter) - Freeware. Photoshop is a paid application.
- [Blender](https://www.blender.org/) - 3D modelling application. 4.0+ is required.
    - [SKkeeper](https://github.com/smokejohn/SKkeeper) - Plugin for applying modifiers to objects with shape keys.

## Blender Plugin Installation
The Blender plugin is an addon for Blender which is required for any mesh or armature importing and exporting.
- Download the [release](https://github.com/AlubJ/BactaTank-Classic-Blender-Plugin/releases) that matches your BactaTank Classic version.
- In Blender, go to `Edit >> Preferences >> Get Extensions`, click the dropdown arrow in the top right and choose `Install from Disk...`. In versions before 4.2, use `Edit >> Preferences >> Add-ons >> Install...`.
- Select the zip and enable the addon.

?> The plugin's year and version should match BactaTank Classic. The patch will never add or change existing features so just use the latest patch.