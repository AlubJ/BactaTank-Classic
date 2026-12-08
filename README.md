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

## Getting Started
### Installation
Installing BactaTank Classic is as simple as extracting the contents of the zip file to its own folder, and running the executable file.

> [!NOTE]
> Windows Defender may attempt to block BactaTank Classic from running, you can just allow it to run. BactaTank Classic does not do anything malicious, and since it is now open source, you can look through the code and build it yourself.

### Game Extraction
Tt Games archive the game files into a proprietary format that uses a proprietary compression scheme. To unpack these game files [QuickBMS](https://aluigi.altervista.org/quickbms.htm) is needed with the [Tt Games BMS script](https://aluigi.altervista.org/bms/ttgames.bms). Alternatively, you can use [Brickvault](https://github.com/connorh315/BrickVault) to extract the files.

To unpack the game files, run QuickBMS, select the BMS script, then select all of the `*.DAT` files using multiselect, then extract to a unique location. Once extracted copy original contents of the game (without the `*.DAT` files) to the extracted contents of the game. Using [Steamless](https://github.com/atom0s/Steamless) you can get the original games to run outside of needing Steam. More info about extracting the games can be found [on the PC Gaming Wiki](https://www.pcgamingwiki.com/wiki/Engine:Nu2#Extracting_game_files).

> [!NOTE]
> Only the PC versions of the compatible games are supported by BactaTank Classic. It will not work on any other Tt Games LEGO Game or console version.

### Recommended Tools
- [Paint.NET](https://getpaint.net/) - an image editor capable of exporting DirectDraw Surface (`*.dds`) textures. (Alternatives are [GIMP](https://www.gimp.org/) and Photoshop with the [nVidia Texture Tools plugin](https://developer.nvidia.com/texture-tools-exporter)).
- [Blender](https://www.blender.org/) - a free and open-source 3D modelling application. Blender is required when editing meshes since BactaTank Classic has a bespoke plugin made for it. Version 4.0+ is required.

### Installing The Blender Add-on
Installing the Blender Add-on is required if you want to edit meshes within a model. To install, in Blender go to `Edit >> Preferences >> Add-ons`, select the dropdown arrow button and select `Install local from disk`. Select `bactatank-blender-addon-v[version].zip`. After installing you can enable the plugin and the BactaTank Classic features will now be present. The version of the plugin you select should match the version of the tool you have.

### Useful Resources
- [Tt Games Modding Discord Server](https://discord.gg/ttgames-lego-modding-539431629718945793)

### Additional Notes
> [!NOTE]
> BactaTank Classic only supports editing `*_PC.GHG` files.

> [!NOTE]
> The supported games will be referred to as their abbreviated forms (TFTG, TCS, LIJ1, LB1 and Narnia respectively).

## Versioning
This tool uses a combined date-semantic versioning system. Versions will always be formatted as `YYYY.Version.Patch`. The blender plugin version will always match the version of BactaTank Classic it targets. The year only indicates what year the tool released in, the version indicates that features have been added or removed and the patch is for bug fixes. A version could look like `2027.2.17`.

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
