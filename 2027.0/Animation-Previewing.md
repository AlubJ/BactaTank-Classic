# Animation Previewing
BactaTank Classic can play the games' animations on your model, so you can check how meshes, weights, locators and face shapes show in motion. Animations are view-only and are not saved into the `*.bmodel` file.

## Animation Files
There are two kinds of animation file:
- `*.AN3` - Skeletal animations, which move the armature's bones.
- `*.BSA` - Blend shape animations, which play shape keys, such as facial expressions.

Animations are in the game's extracted files, alongside the model files.

## Opening Animations
Use `Animation >> Open...` to open one or more animation files, or `Animation >> Open Folder...` to open every `*.AN3` and `*.BSA` file in a folder. You can also drag and drop animation files onto the Animations window, or anywhere else in the window.

Animations with the same name are paired together so an idle skeletal animation and the matching blend shape animation show in the list as the same item. Each item in the list will show `AN3` or `BSA` next to it. 

## Playing an Animation
Click an animation in the animations window to play it. In the timeline window:
- **Play and Pause**
- **Stop** - Stops the animation and returns the model to the bind pose.
- **Previous and Next Frame** - Step one frame at a time.
- **Frame rate** - How fast the animation plays.

The timeline has two tracks, animation and blend. You can pick a different animation for each track using the dropdowns above. Click or drag on the timeline to scrub through the animation.

## Removing Animations
Right-click an animation and select `Remove`, or use `Animation >> Clear Animations` to remove all of them.

## Recording
Use `Animation >> Record...` or the record button on the timeline to save the preview as a PNG sequence or a GIF.
- **Format** - A folder of numbered PNGs with transparent backgrounds or a single GIF.
- **Record** - `Animation` records the playing animation between a start and end frame. `Time` records for a set length without an animation, which is useful for scrolling textures.
- **Frames Per Second**, **Width** and **Height** - The size and frame rate of the recording.
- **Anti-Aliasing** - Smooths edges in the recording.

The recording uses the viewport's camera and display settings so make sure you set the view up before you record.