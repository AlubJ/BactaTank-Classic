# Textures
Textures are the images applied to a model. BactaTank Classic doesn't edit textures itself. You export them and edit them in an image editor, then bring them back in. For the basics of texture formats and mipmaps, see [Concepts](Concepts?id=textures).

## The Texture Inspector
Selecting a texture in the model window shows it in the inspector:
- **Name** - A name for the texture, used only in BactaTank Classic.
- **Size** - The width and height in pixels.
- **Format** - The DDS compression format, such as `BC1` or `BC3`.
- **Mip levels** - How many mipmaps the texture has.
- **Cubemap** - Whether the texture is a cubemap.
- **Data size** - How much space the texture takes up in the model.

## Adding a Texture
To add a new texture, use `New Texture` to create a blank placeholder which you can later replace, or `Import Texture...` to import from a `*.dds` or `*.png` file. When importing a `*.png` you'll be asked how you want to convert it. Choose `Duplicate Texture` to copy it to a new texture slot.

You can also drag and drop texture files onto the model window. Dropping between two textures inserts the new texture there, and dropping at the end of the list adds it to the end.

?> A new texture isn't used by anything until a material references it. See [Materials](Materials).

## Removing a Texture
Right-click a texture and choose `Remove Texture`. Any materials that used the texture get cleared.

## Replacing a Texture
Right-click a texture and choose `Replace Texture...`, or drag and drop a file onto the inspector. Every material that uses the texture will use the new one.

## Reloading a Texture
When you import, export or replace a texture, BactaTank Classic remembers the file you used. Right-click the texture and choose `Reload Texture` to load that file again. This makes interation quick and easy.

?> The remembered file intentionally isn't saved in your `*.bmodel` project and will be lost on saving and opening.

## Exporting a Texture
Right-click a texture and choose `Export Texture...`. To export several textures at once, select and export them together, or use `Export all Textures...` from the Textures list's context menu. Exported textures are named by their position in the list, such as `texture0.dds`.

## Saving From an Image Editor
When you save a texture from your image editor, choose the compression format and generate mipmaps. See [DDS Files](Concepts?id=dds-files) for which format to use.

### Paint.NET
Use `File >> Save As...` and choose `DirectDraw Surface (DDS)`. In the DDS options:
- **Compression Method** - Choose `BC1 (DXT1)` or `BC3 (DXT5)`.
- **Generate Mip Maps** - Enable this.
- **Cube Map from crossed image** - Only for cubemaps. See [Cubemaps](#cubemaps).

### GIMP
Use `File >> Export As...` and change the file extension to `.dds`. In the export options:
- **Compression** - Choose `BC1/DXT1` or `BC3/DXT5`.
- **Save type** - Use `All visible layers`, or `As cube map` for cubemaps.
- **Mipmaps** - Choose `Generate mipmaps`.

### Photoshop with NVIDIA Texture Tools
Use `File >> Save As...` and choose `DDS - NVIDIA Texture Tools Exporter`. In the exporter:
- **Format** - Choose `BC1a` or `BC3`.
- **Generate Mipmaps** - Enable this.

![Texture save settings](assets/walkthrough-texture-saving.png)

## Normal Maps
Normal maps add surface detail without extra geometry. The games store them differently to most tools and modern games. A normal map made in another program won't look right until it's converted.

- **Swizzled channels** - The red and alpha channels are swapped, giving `AGBR` instead of `RGBA`. DXT5 stores green and alpha at the highest quality, so this keeps the normals accurate after compression.
- **OpenGL standard** - The green channel is flipped compared to DirectX normal maps.

To convert a normal map, use `Tools >> Swizzle Texture`. Always save normal maps as DXT5 so the alpha channel keeps its quality.

?> BactaTank Classic will treat `DXT1` normal maps as OpenGL standard and anything else as the swizzled standard.

## Cubemaps
Cubemaps are six images folded into a cube and used for reflections. In a `*_PC.GHG` file, a cubemap counts as six textures, with one for each face. You can replace a cubemap with another cubemap, but you can't replace a regular texture with a cubemap.

## Limitations
### Texture Sizes
Texture width and height must be powers of two, such as `512x256`. A size like `135x423` may crash BactaTank Classic or the game.

The largest supported size is `4096x4096`, but large textures slow down loading. `1024x1024` is enough for almost everything.