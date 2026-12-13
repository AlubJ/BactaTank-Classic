![BactaTank Classic Backdrop](assets/logoMain.png)<br>
BactaTank Classic is a character creator and viewer for classic LEGO video games developed by Tt Games. If you like this tool, and are able to support me financially, I would greatly appreciate it if you could throw me a few bucks [here](https://ko-fi.com/Y8Y219SKRX).

<!---------------------------------[ Buttons ]---------------------------------->

<div align = center>

[![Badge License]][License]   [![Badge Support]][Support]   [![Badge Documentation]][Documentation]   [![Badge Discussions]][Discussions]

</div>

<!---------------------------------------------------------------------------->

[License]: LICENSE
[Support]: https://ko-fi.com/Y8Y219SKRX
[Documentation]: https://docs.alub.dev/BactaTank-Classic/
[Discussions]: https://github.com/AlubJ/BactaTank-Classic/discussions


<!---------------------------------[ Badges ]---------------------------------->

[Badge License]: https://img.shields.io/badge/License-MIT-blue
[Badge Support]: https://img.shields.io/badge/Support%20Me-Ko--Fi-red
[Badge Documentation]: https://img.shields.io/badge/Documentation-violet
[Badge Discussions]: https://img.shields.io/badge/Discussions-purple

<!---------------------------------[ Content ]---------------------------------->

## Supported Platforms
BactaTank Classic is only officially supported on Windows 10 and 11. Linux compatibility has not been officially tested, though BactaTank Classic may work through compatibility layers such as Wine or Proton.

## Compatible Games
This table outlines which games are compatible with BactaTank Classic. Support includes the non-LEGO games of the time since they use similar formats.

| Game                                        | Supported     |
| ------------------------------------------- | ------------- |
| LEGO Star Wars: The Videogame               | ❌            |
| LEGO Star Wars II: The Original Trilogy     | ❌            |
| Bionicle Heroes                             | ❌            |
| Transformers: The Game                      | ✅            |
| LEGO Star Wars: The Complete Saga           | ✅            |            
| LEGO Batman: The Videogame                  | ✅            |
| LEGO Indiana Jones: The Original Adventures | ✅            |
| The Chronicles of Narnia: Prince Caspian    | ✅            |

## Installation
### Requirements
- Windows 10 or 11.
- A DirectX 11 compatible graphics card.
- PC versions of the supported games. Console versions are not supported.

> [!NOTE]
> Linux isn't officially supported, but BactaTank Classic may run through Wine or Proton.

### Installing BactaTank Classic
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

> [!NOTE]
> The plugin's year and version should match BactaTank Classic. The patch will never add or change existing features so just use the latest patch.

## Reporting bugs
If you encounter any bugs in BactaTank Classic, please submit a [bug report](https://github.com/AlubJ/BactaTank-Classic/issues). When submitting a bug report please paste any errors, screenshots and files used alongside a descriptive replication.

## Requesting features
If you have a feature which you think will make BactaTank Classic a better tool, please submit a [feature request](https://github.com/AlubJ/BactaTank-Classic/issues)! I'd love to know what you think could be better in the tool.

## Contacting
If you have an issue and need to contact me personally, you can either message me on Discord: `@alub` or send me an email at `contact @ alub dot dev`. Any bug reports or feature requests can be filed here as a GitHub Issue.

## Legal Disclaimer & Usage Notice
This software is not affiliated, associated, authorized, endorsed by, or in any way officially connected with the LEGO Group, TT Games Studios, Lucasfilm Ltd., WarnerMedia, or any of their subsidiaries or affiliates. All trademarks and copyrights belong to their respective owners.

This tool is provided for educational and entertainment purposes only. It does not include or distribute any official game files. Users must use their own legally obtained copies of the game.

Do not share, upload, or distribute original game files, bulk asset extractions, or modified game packages containing significant portions of the game’s content. Doing so may violate copyright law and the terms of service of the original game publishers.

Use this tool responsibly and at your own risk.