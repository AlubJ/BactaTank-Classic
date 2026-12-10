# Creating a Character
This walkthrough shows you how to make a very simple mod by changing a character's texture and adding it in the game. This assumes you've [installed BactaTank Classic](Installation) and [prepared your game](Installation?id=preparing-your-game).

!> Before changing anything, you should make a copy of the original character model you're going to edit.

## Open the Model
To open the model, click `Open Model` on the welcome window and select the character's `*_PC.GHG` file. Once the model has been imported into BactaTank Classic it will appear in the viewport.

## Exporting the Texture
In the model window, open the `Textures` list and click through the textures until you find the one you want to edit. The main body texture is usually stored on the first texture. The inspector will show the focussed texture. Right-click the texture and choose `Export Texture...` and then save it somewhere.

![Exporting a texture](assets/walkthrough-export-texture.png)

## Editing the Texture
In your preferred image editor outlined [here](Installation?id=recommended-tools), open your texture and begin making edits. Once the texture is edited to your liking, save your texture over the exported `*.dds` file. Make sure to follow the [texture export settings the game supports](Concepts?id=dds-files) when exporting.

![Texture save settings](assets/walkthrough-texture-saving.png)

?> If you change the size of your texture, keep the size at a power of two.

## Replacing the Texture
Back in BactaTank Classic, right-click the texture and choose `Replace Texture...` and select the edited texture. Alternatively, if you saved over the exported file, you can choose `Reload Texture` which reloads wherever the texture was saved to or replaced from last.

If you're replacing from a `*.png` file, you can choose the compression settings the texture imports with. All textures are converted to a DDS file on import as that's how the game stores them.

## Saving the Model
To save the model, use `File >> Save Model` and save as a `.bmodel` file. This is your "project" file and is the file you come back to later if you want to change more stuff.

## Exporting the Model
To export the model, use `File >> Export`. Usually, the export path is set to the last model you opened, if it isn't set the export file as the path to your character's `*_PC.GHG` file by clicking the `...` button. Once the path is set, you can click `Export`.

![Export model window](assets/walkthrough-export-model.png)

?> The version select is for selecting the export version. Leave this as is unless you're porting models between games, however, this is an advanced feature.

## Test in Game
If you run the game and select the character you edited, your new texture should appear in game.

## Further Reading
Please read over the guides pages to get a larger understanding in editing specific things you want.