# Exporting
Exporting writes the model to a `*.GHG` file the game can load. The exported model will only store what it needs to. Some things that are in your `*.bmodel` file is either left out or combined. Always keep your `*.bmodel` as your working model.

## Exporting a Model
To export a model, use `File >> Export`. `Export File` is the file that is going be exported and is usually filled in with the last file you exported or the file you imported. `Export Version` defaults to the model's version. You can change the version to port the model between games.

Before exporting, check any issues that may have arisen while editing.

## Merging
On export, BactaTank Classic will merge resources together that break certain limits.

### Layer Placements & Game Models
The game can only store one game model per slot on each layer. For static slots, this is one per bone. When exporting, layer placements that share a layer and slot are merged into one. Static placements are merged with any that share the same bone on that layer.

Game models aren't stored in the GHG the same as they are in BactaTank Classic. They're rebuilt based on how you've placed them on the layers. Game models will be exported once for each slot they're used in.

## What's Not Exported
BactaTank Classic will not export certain things:
- **Unused game models** - Game models that have not been used on any layer.
- **Unused meshes** - Meshes that have not been used on any game model.
- **Empty game models** - Game models with no entries.
- **Names** - Only bone, locator and layer names are stored in the GHG. Mesh, material, game model and texture names are not exported.

## Mesh Order
Meshes are written in the order they're used by the layers and not in the order they appear in the mesh list.

## Conversion
Converting between games can sometimes lose data. Most of the time it isn't that important to the characters but sometimes is quite important.

### Version 1 (Transformers: The Game)
Version 1 does not support shape keys and are not exported.