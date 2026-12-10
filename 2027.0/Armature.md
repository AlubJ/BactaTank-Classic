# Armature
The armature is the model's skeleton. Animations move the bones, which moves the skinned and static meshes. For how the armature fits into the rest of the model, see [Model Structure](Model-Structure).

Unlike other resources, a model has one armature, you can't add or remove it. You can only replace it entirely.

## The Bone Inspector
- **General** - The bone's name, its parent, how many children and locators it has, and its flags.
- **Bind Pose** - The bone's position, rotation and scale relative to its parent, and its position in the world.
- **Other** - The bone's locator offset.

## Exporting the Armature
Use `Model >> Export Armature...`, or right-click the Bones list, and save it as a `*.barm` file. You'll need this in Blender to edit skinned meshes. See [Meshes](Meshes?id=static-and-skinned-meshes).

## Replacing the Armature
Use `Model >> Replace Armature...` and select a `*.barm` file. Anything attached to it will start using the new bones. This can sometimes require a manual reassignment of bones.

## Editing in Blender
### Importing
Use `File >> Import >> BactaTank Classic >> Armature (.barm)`. When making armature edits, be mindful how you add new bones. Exporting an unchanged armature will export it as it originally came in.

!> Be mindful when deleting or reordering bones. Meshes, layers and locators will need reassigning to the correct bones when a change like that is made.

### Exporting
Select the armature and use `File >> Export >> BactaTank Classic >> Armature (.barm)`, then replace the armature in BactaTank Classic.

## Bind Pose and Animations
The bind pose is the pose the meshes were modelled in. Animations move bones relative to their parents so moving a bone changes where the children are in the bind pose. This could affect animations, but usually doesn't. Any bone edits will need new animations to go along with the armature. Check your changes with [Animation Previewing](Animation-Previewing).

## Limitations
- An armature can have at most 64 bones.
- Each mesh can use at most 8 bones. See [Meshes](Meshes?id=weights).