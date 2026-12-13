# Concepts
This page covers the general 3D concepts you'll come across when modding. If you've worked with 3D models before you can skip this page. Concepts specific to Tt Games models are covered in [Model Structure](Model-Structure).

## Models
A model is everything that makes up a character or object. What meshes, textures, materials the model contains and the armature that allows for animation. In Tt Games titles a character model is a single `*.GHG` file containing all of these.

## Textures
A texture is an image wrapped onto a model's surface. Most textures are color images, but some store other information, such as how shiny a surface is or how rough a surface is.

### DDS Files
Tt Games use the DDS (DirectDraw Surface) format, which stores textures compressed in a form the graphics card can read directly. The supported formats are:
- `DXT1`/`BC1` - One bit of transparency, either fully transparent or fully opaque, useful for textures with no transparency, such as the main model texture. Transparent texels are always fully black.
- `DXT3`/`BC2` - Four bits of transparency, not used in any default models. You may come across this if dealing with textures from LEGO Star Wars I+II, but it should otherwise be avoided due to being the same size as the much higher-quality DXT5.
- `DXT5`/`BC3` - Eight bits of transparency, this is useful for any textures that require transparency, such as face textures.

?> DDS files are lossy compressed. Texture details will end up being crunched down in most cases, though, the models are usually far enough away from the camera for you to see those compression artifacts.

### Mipmaps
Mipmaps are smaller copies of a texture, each one is half the size of the last. The game uses the smaller textures when the model is far away, which keeps textures from shimmering and saves memory. Textures should have their width and height as powers of two (for example 64, 128, 256 or 512) so the mipmaps can be made cleanly.

### Cubemaps
Cubemaps are textures mapped onto the six faces of a cube, when editing cubemaps in programs like Paint.NET and viewing them on image searches, etc, they'll usually be laid out in a cross pattern. However, in the DDS file, cubemaps are treated as six separate textures for each face.

Tt Games stores a cubemap as one texture with all six faces, followed by five padding slots that only exist to take up those texture indices. Previous versions of BactaTank Classic had the texture indices match those in the file, where any textures that come after a cubemap jumped up by five texture slots. In v2027.0 onwards, the cubemap texture padding slots are flattened and treated as one texture, and on export, will create the blank padding texture slots for each face.

See [Textures](Textures).

## Materials
A material defines how a surface is rendererd. How shiny it is, what textures it uses, whether it has reflections or not. All meshes within a model file must be rendered with a material.

See [Materials](Materials) and [Material Fields](Material-Fields).

## Meshes
A mesh is the shape of part of a model, made of vertices joined into triangles.

### Vertices
A vertex is a point in 3D space. As well as its position, each vertex can store extra information:
- **Normal** - The direction the surface faces at that point, used for lighting.
- **Tangent** - Used alongside the normal for normal mapping.
- **UVs** - Where the vertex is on a texture so the texture can be wrapped onto the mesh.
- **Vertex color** - A color stored per vertex, which can tint or shade the surface.
- **Weights** - Which bones the vertex is attached to when animating. See [Skinning](#skinning).

### Triangles & Strips
Meshes are made of triangles. Typically, meshes are made out of a list of triangles where each triangle is defined separately from the last. Tt Games stores these as strips instead where the last two vertices always makes up the next triangle. Triangle strips store less data than lists which makes them ideal for video games.

![Triangle strips](assets/concept-triangle-strips.png)

### UV Mapping
UV mapping is how a flat texture is laid onto a 3D surface. Each vertex has a UV coordinate that plots onto the texture, with `0, 0` at the top-left corner and `1, 1` at the bottom-right corner. The [UV Viewer](Interface-Tour#windows) shows a mesh's UVs.

?> Blender stores UVs as `0, 0` for the botton-left and `1, 1` as the top right.

See [Meshes](Meshes).

## Skinning
Skinning is how a mesh deforms with a skeleton.

### Armatures and Bones
An armature (or skeleton) is a hierarchy of bones. Each bone has a parent, thus moving an arm also moves the hand attached to it. The meshes that are skinned to the armature deform around the armature to move.

### Weights
Each vertex stores a weight which defines how much each bone deforms that vertex. A vertex can have up to 3 bones affecting it.

?> Tt Games meshes can be weighted to at most 8 bones each and each vertex to at most 3 bones.

### Bind Pose
The bind pose is the pose the model was built in, before any animation is applied. Animations are calculated relative to it.

See [Armature](Armature).

## Shape Keys
Shape keys (also called morph targets, blend shapes or dynamic buffers) store alternative positions for a mesh's vertices. Blending between them changes the mesh's shape without bones, which is how faces change expression and hands change poses.

See [Meshes](Meshes).

## Depth and Draw Order
The graphics card has a depth buffer that records how far away each drawn pixel is, so closer surfaces hide the ones behind them. Transparent surfaces complicate this, because the order they're drawn changes how these surfaces draw. Sometimes holes can be cut out because a transparent surface has been drawn before an opaque one. Tt Games controls the draw order with each material's sort priority. BactaTank Classic's viewport aims to be as accurate to the game as possible.

See [Draw Order](Draw-Order).