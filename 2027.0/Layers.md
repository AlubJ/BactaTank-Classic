# Layers
Layers are what the game actually draws. Each layer is a list of placements and each placement puts a game model into the scene. For how layers fit into the rest of the model, see [Model Structure](Model-Structure).

Unlike other resources, layers can't be imported or exported.

## Adding a Layer
To add a new layer, use `Model >> New Layer` or the right-click context menu.

## Removing a Layer
To remove a layer, right-click it and choose `Remove Layer`. Its game models stay in the model, but game models that aren't placed on any layer aren't drawn and their meshes aren't exported.

## Layer Names
In the `*.GHG`, layer names are stored with a `TT` prefix and the layer's number, such as `TT0_Head_NG`. BactaTank Classic removes the prefix and adds it back when exporting.

## Layer Order
The game uses layers by index in the order that they appear in the list. For example, the face layer is the first one, the game will access it by index `0`. For example:

```js
layers_special=0,1,5
layers_high=0,2,5
layers_medium=0,3,5
layers_low=0,4,5
layers_dead=0,5,6
hair_layer_index=5
```

## Placements
Each placement puts one game model into the scene. You can add, remove and reorder placements in the Inspector.
- **Game Model** - The game model to place.
- **Type** - How the game model moves with the armature:
    - **Skinned** - The game model's meshes deform with the bones they're weighted to.
    - **Static** - The whole game model is attached rigidly to one bone.
- **Bone** - The bone a static placement is attached to.
- **Slot** - Which slot the placement goes in, worked out from its type and whether its game model has shape keys.

### Slots
Every layer has four slots:

| Slot          | Type    | Shape keys |
| ------------- | ------- | ---------- |
| Static        | Static  | No         |
| Skinned       | Skinned | No         |
| Static Blend  | Static  | Yes        |
| Skinned Blend | Skinned | Yes        |

Placements that share a slot are merged into one game model when exporting. For static placements, only those attached to the same bone are merged.

### Visibility Flags
With `Advanced Material Editing` enabled in the preferences, placements also show their visibility flags. Placements merged into one slot should use the same flags.

## Viewing Layers
You can use the layers button in the viewport toolbar to show or hide layers. Ctrl-click a layer to show only that layer.