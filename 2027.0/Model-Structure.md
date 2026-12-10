# Model Structure
This page explains how everything in a Tt Games model files fit together. Each part has its own guide page but they all rely on eachother in different ways. If you're new to 3D as a whole, please read [Concepts](Concepts) first.

## Overview
A model is built up in layers of references. Anything that wants to be rendered needs to go through the layers first.

```
Layer
└─ Placement
   └─ Game Model
      └─ Entry
         ├─ Mesh
         └─ Material
            └─ Texture
Armature (bones) <- skinned placements, static placements and locators.
```

Textures are used by materials, materials are used by game models entries, game models are used by layer placements. Everything follows a clear hierarchy.

## Textures
Textures are the images used by the model and are referenced by the materials. A texture can be used by several materials, and a material can use several textures.

See [Textures](Textures).

## Materials
Materials describe how a surface is drawn and which textures it uses. Like textures, a material only appears when a game model entry uses it.

See [Materials](Materials).

## Meshes
A mesh is a single piece of geometry and stores the data for it. It can optionally store shape keys which are used by face and hand meshes for posing them. A mesh never defines its material, instead, a game model entry defines a mesh and a material in a collection of meshes and materials.

See [Meshes](Meshes).

## Game Models
A game model is a list of mesh and material pairs. A character's body might be one game model made of a bunch of meshes and materials.

See [Game Models](Game-Models).

## Layers
Layers are what the game actually draws. Each layer is a list of placements, and each placement puts one game model into the scene in one of two ways:
- **Skinned** - The game model's meshes deform with the armature using their weights. Used for bodies and anything that bends.
- **Static** - The whole game model is attached rigidly to one bone and moves with it. Used for things like hair, helmets, weapons and other accessories.

Each placement also lands in a slot, which BactaTank Classic works out for you. Game models with shape keys go in the blend slots:

| Slot          | Placement | Shape keys |
| ------------- | --------- | ---------- |
| Static        | Static    | No         |
| Skinned       | Skinned   | No         |
| Static Blend  | Static    | Yes        |
| Skinned Blend | Skinned   | Yes        |

See [Layers](Layers).

## Armature
The armature is the model's skeleton. Animations move its bones and anything that is attached to those bones:
- Skinned placements deform with the bones their meshes are weighted to.
- Static placements follow the bone they're attached to.
- Locators follow their bone.

The armature is shared by the whole model, so meshes from another model will only animate correctly if they were weighted to a matching skeleton.

See [Armature](Armature).

## Locators
Locators are named points attached to bones. The game uses these to position things that aren't part of the model, such as items and effects.

See [Locators](Locators).

## Removing and Unused Resources
Because everything works by reference, removing something affects whatever references it:
- Removing a mesh also removes the game model entries that use it.
- Removing a material leaves the game models entries that use it without a material.
- Textures, materials, meshes or game models that nothing references isn't drawn. They are still saved with the `*.bmodel`. See [Exporting](Exporting).