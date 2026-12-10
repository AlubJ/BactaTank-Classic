# Opening a Model
## Welcome Window
When opening BactaTank Classic, the welcome window will be the first thing you see. This window lists all of your recently opened models and has buttons to create a new model or open an existing model. If you're opening BactaTank Classic for the first time, your recent files list will be empty and you won't have any model templates to choose from, so start by opening a model from the game using the `Open Model` button. You can also drag and drop a `*.ghg`, `*.gsc` or `*.bmodel` file onto the window to open it.

?> Only `*_PC.GHG` and `*_PC.GSC` files are supported. Files from other platforms or later Tt Games titles won't open.

?> `*.GSC` files are scene files, such as level and object models. They open in read-only mode, which means you can view them and export resources, but you can't edit or save them.

![Welcome window](assets/window-welcome.png)

## Model Templates
Model templates are reusable models you can use as a base. You'll have to add your own templates into the templates folder. To do so, click the folder icon in the top-right corner and drag and drop any `*.ghg` or `*.bmodel` files and then click the reload button. Templates open as a new file, so you'll need to choose where to save them. You can download model templates in the [Tt Games modding Discord server](https://discord.gg/ttgames-lego-modding-539431629718945793).

![New model window](assets/window-new-model.png)

## BactaModels
BactaTank Classic model files (`*.bmodel`) are your "projects". They store everything that is in your project, including anything that can get stripped when exporting a model, such as material names and unused resources. You should use this as your working project file when making mods.

## Recovering a Model
If BactaTank Classic ever crashes unexpectedly, it saves the open model so you can recover it. The next time you start the tool, you'll be asked if you want to open the recovered model or not. Recovered models open as new models so you'll need to choose where to save them.