# Meshes
Meshes are the geometry that makes up a 3D model. BactaTank Classic doesn't have a mesh editor itself, instead you must edit in Blender with the [Blender plugin](Installation?id=blender-plugin-installation). For how meshes fit into the rest of the model, see [Model Structure](Model-Structure).

## The Mesh Inspector
- **General** - The mesh's name, used only in BactaTank Classic.
- **Geometry** - The vertex, triangle and index counts, and how many shape keys the mesh contains.
- **Skinning** - The bones a mesh is weighted to, up to 8. These are used to fix meshes moved between models. See [Bone Links](#bone-links).
- **Used By** - Which game models use this mesh.
- **Blend Shapes** - The mesh's shape keys.

## Adding a Mesh
To add a new mesh, use `Import Mesh...` to add a mesh from a `*.bmesh` file, or `Duplicate Mesh` to create a copy of the mesh.

?> A new mesh isn't drawn until a game model entry uses it. See [Game Models](Game-Models).

## Removing a Mesh
Right-click a mesh and choose `Remove Mesh`. Any game model entries that used the mesh are removed too.

## Replacing a Mesh
Right-click a mesh and choose `Replace Mesh...`, or drag and drop a `*.bmesh` onto the Inspector.

## Reloading a Mesh
Right-click a mesh and choose `Reload Mesh` to load the file it was last imported, exported or replaced from.

## Exporting a Mesh
Right-click a mesh and choose `Export Mesh...` to save it as a `*.bmesh` file. To export several at once, select and export them together, or use `Export All Meshes...` from the meshes list's context menu.

## Editing in Blender
These docs do not teach Blender. If you're new to it, learn the basics first.

### Static & Skinned Meshes
There are two types of meshes for where it matters. A static mesh and a skinned mesh. Static meshes aren't weighted to any bones and instead are attached rigidly to a bone in the layers. Skinned meshes are weighted to bones and not set to be attached to any bones in the layers.

Static meshes can be edited on their own without needed an armature, for editing skinned meshes you'll need to import an armature first. See [Armature](Armature) for exporting it.

### Importing into Blender
For skinned meshes:
1. Import the armature using `File >> Import >> BactaTank Classic >> Armature (.barm)`.
2. Select the armature and import the mesh using `File >> Import >> BactaTank Classic >> Mesh (.bmesh)`.

For static meshes, you only need to import the mesh using `File >> Import >> BactaTank Classic >> Mesh (.bmesh)`.

?> You can select multiple `*.bmesh` files when importing into Blender.

### Exporting from Blender
Select the meshes you want to export and use `File >> Export >> BactaTank Classic >> Mesh (.bmesh)`.
- **Selected Only** - Export only the selected meshes. Turn this off to export all meshes.
- **Tangents** - Write the tangets. Use this if you want to use a normal map on your model.

?> You can export multiple `*.bmesh` files when exporting from Blender.

### Weights
Each vertex can only be influence by at most 3 bones and each mesh can only be influenced by at most 8 bones. When you export from Blender, the plugin will:
- cap each mesh to 3 bones influences and remove the bones with the weakest influence.
- split the mesh up into sub-meshes when the total bone count exceeds 8 bones.

?> A split mesh will export into multiple files. Make sure you import all of these meshes and assign them into a game model.

### Shape Keys
Shape keys are used to pose a characters face or hands. Whem importing into Blender, the plugin will import these as shape keys `Key X`. When exporting edited shape keys, be mindful that the export will write them in the order they appear in the list.

!> The material used with the mesh needs `Morphs` enabled in its vertex format or the shape keys won't animate.

?> Blender can't apply modifiers to a mesh with shape keys. Use [SKkeeper](https://github.com/smokejohn/SKkeeper) to apply them while keeping the keys.

## Moving Meshes Between Models
You can export a mesh from one model and import it into another. Skinned meshes will need their bones reassigning which you can do in the inspector.

### Bone Links
A mesh stores which bones it uses. Think of these as a bone palette. The mesh needs to know what bones it needs to grab data from. This is a really archaic form of optimization.

### Vertex Formats
The material a mesh is drawn with decides which vertex data the game reads. You'll need to be mindful when selecting your materials and which vertex format they contain and whether they have all the data you need.

## Limitations
### Vertex Count
A mesh can have at most 65,535 vertices, because the games index vertices with 16-bit numbers. The Blender plugin splits meshes that exceed it.

### Bones
At most 8 bones per mesh and 3 per vertex. See [Weights](#weights).

### Unused Meshes
Meshes that aren't used by a placed game model aren't exported to the `*.GHG`. They're still stored in your `*.bmodel` file.