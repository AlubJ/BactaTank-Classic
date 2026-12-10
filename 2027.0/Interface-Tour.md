# Interface Tour

![Default layout](assets/layout-default.png)

## Windows
- **Model** - Lists editable resources in the model which you select to edit.
- **Viewport** - The whole model 3D preview. Click and drag to orbit the camera and use the mouse wheel to zoom.
- **UV Viewer** - View UVs of meshes. It shares a tab with the viewport.
- **Inspector** - This is where you view and edit resources in the model. It shows whatever is focused in the model window.
- **Scene** - Viewport display options. It shares a tab with the inspector.
- **Animations & Timeline** - This is for adding animations and previewing them.
- **History** - The undo/redo history. Hidden by default, open it using `Window >> History`.

### Docking
Windows can be moved and docked elsewhere if you prefer, just grab the window tab and move it about. Your layouts save if you've enabled them to in the preferences. You can reset the layout to the default in `Window >> Reset Layout`.

## Menu Bar
- **File** - Any file operations like importing, opening, saving and exporting.
- **Edit** - Any edit operations like undoing, redoing and doing things with resources.
- **Animation** - Any animation operations like loading and playing.
- **Model** - Any model operations like adding and importing resources.
- **Tools** - Any tools that run separate from any BactaTank Classic feature.
- **Window** - Opening and closing windows and the console.
- **Version Ident** - This shows the current version of BactaTank Classic.

## Concepts
### Selection
Selection works similarly to any other application with a few caveats. Selecting an item "focusses" onto that item and shows in the inspector. Multi-select works only in one category of resource, and the focused item will show in the inspector. You can only ever edit the focused item. Selection also has a history. use your mouse forward and backward buttons to go through your selection history or use `Edit >> Forward` and `Edit >> Back`.

### Context Menus
Some items have right-click context menus, such as the resource list items and animation window. These mimic the menu bar operations.

### Drag & Drop
You can drag and drop resources to do certain operations. These work based on the drop target.
- **Inspector Window** - Dropping on the inspector window will replace the focused resource.
- **Model Window** - Dropping on the model window will either add or insert. When hovering at the end of the list, the file will be appended to the end and in between any resource it will be inserted. Multiple files will always be appended onto the end.
- **Anywhere else** - Dropping files anywhere else will either add a resource if it's the right format, open or import a model, or add animations to the previewer.

### Read-only
When viewing GSCs, BactaTank Classic will be in a read-only mode. All editable properties will be disabled.