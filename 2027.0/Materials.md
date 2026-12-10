# Materials
Materials decide how a surface is drawn. Which textures it uses, how it reacts to light, whether it's transparent and whether it moves. For how materials fit into the rest of the model, see [Model Structure](Model-Structure).

## The Material Inspector
Selecting a material shows a preview at the top of the inspector, followed by its settings grouped into categories:
- **General** - The material's name and diffuse color.
- **Texture Layers** - The textures the material uses. The base layer is the main texture, and up to three more layers can be blended over it.
- **Normal Mapping** - Adds surface detail using a normal or parallax map.
- **Lighting** - How the surface reacts to light, such as plain, shiny or environment lit.
- **Specular & Reflections** - Highlights, specular maps, fresnel and environment map reflections.
- **Transparency** - Blend mode, culling and alpha testing.
- **UV Scrolling** - Moves textures across the surface, for things like water, screens and energy effects.
- **Used By** - Which game models use this material.

### Advanced Material Editing
Enabling `Advanced Material Editing` in the preferences shows the rest of the material's settings. Extra effects, lightmaps, vertex format and the raw values. Most mods will never need these, and changing them without knowing what they do could make a material render incorrectly or crash the game.

## Changing Things
It's futile to list the common things you can change in the material inspector. Just have a play around and see what effects and cool things you can make. All material field properties are outlined in [Material Fields](Material-Fields).

?> BactaTank Classic doesn't render everything the games can, such as refraction. If a material looks different in game, please check [Renderer Differences](Renderer-Differences).

## Adding a Material
To add a material, use `New Material` to create a new material with default properties, `Import Material...` to import from a `*.bmat` file, and `Duplicate Material` to copy it to a new material slot.

?> A new material isn't drawn until a game model entry uses it. See [Game Models](Game-Models).

## Removing a Material
Right-click a material and choose `Remove Material`. Game model entries that used it are left with no material.

## Replacing a Material
Right-click a material and choose `Replace Material...` to load a `*.bmat` file in its place.

?> Materials refer to textures by their index in the texture list. A material from another model will use whatever textures are at the same index in the model, you may need to set the textures again.

## Reloading a Material
Right-click a material and choose `Reload Material` to load the file it was last imported, exported or replaced from.

## Exporting a Material
Right-click a material and choose `Export Material...` to save it as a `*.bmat` file. To export several at once, select and export them together, or use `Export All Materials...` from the Materials list's context menu.