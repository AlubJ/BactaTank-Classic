# Game Models
Game models are a collection of mesh and material pairings, used by layers. For how game models fit into the rest of the model, see [Model Structure](Model-Structure).

## Adding a Game Model
To add a new game model, use `Model >> New Game Model` or use the right-click context menu. To copy an existing game model, right-click it and choose `Duplicate Game Model`.

## Removing a Game Model
To remove a game model, right-click the game model and use `Remove`. Layers that used the game model will have their placements removed and meshes that were attached to the game model will be orphaned.

## Game Model Entries
Each game model contains a list of entries, each pairing a mesh with a material. You can add, remove and reorder entries in the inspector, and several entries can use the same mesh.

### Skinned and Static Meshes
A game model's meshes should be either all skinned or all static, matching the layer placement that uses the game model.

### Shape Keys
If any mesh in a game model has shape keys, the whole game model is placed into a blend slot. See [Layers](Layers).

### Vertex Formats
A mesh used in several entries must use materials with the same vertex format.

## Placed On
The inspector lists every layer placement that uses the game model.