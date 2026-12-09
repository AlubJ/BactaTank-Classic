///
/// Initialise all shortcuts
///
function AppInitShortcuts()
{
    static _emptyFunction = function () {};
    
    // Window shortcuts
    CutterBindAdd("window.console.toggle", "Toggle Console", "F11");
    CutterBindAdd("window.layout.reset", "Reset Layout", "F8");
    
    // File
    CutterBindAdd("file.new", "New Model", "Ctrl+N");
    CutterBindAdd("file.open", "Open Model", "Ctrl+O");
    CutterBindAdd("file.save", "Save Model", "Ctrl+S");
    CutterBindAdd("file.save.as", "Save Model As", "Ctrl+Shift+S");
    CutterBindAdd("file.import", "Import Model", "Ctrl+I");
    CutterBindAdd("file.export", "Export Model", "Ctrl+E");
    
    // Edit
    CutterBindAdd("edit.undo", "Undo", "Ctrl+Z");
    CutterBindAdd("edit.redo", "Redo", "Ctrl+Shift+Z");
    CutterBindAdd("edit.selection.back", "Back", "Alt+Left");
    CutterBindAdd("edit.selection.forward", "Forward", "Alt+Right");
    
    CutterBindAdd("edit.resource.replace", "Replace Resource", "Ctrl+Shift+R", undefined);
    CutterBindAdd("edit.resource.reload", "Reload Resource", "Alt+R", undefined);
    CutterBindAdd("edit.resource.remove", "Remove Resource", "Delete", undefined);
    CutterBindAdd("edit.resource.duplicate", "Duplicate Resource", "Ctrl+Shift+D", undefined);
    CutterBindAdd("edit.resource.export", "Export Resource", "Ctrl+Shift+E", undefined);
    
    CutterBindAdd("edit.preferences.open", "Open Preferences", "Ctrl+Shift+P");
    
    // Model
    CutterBindAdd("texture.new", "New Texture", "", undefined);
    CutterBindAdd("texture.import", "Import Texture", "", undefined);
    CutterBindAdd("texture.export.all", "Export All Textures", "", undefined);
    CutterBindAdd("material.new", "New Material", "", undefined);
    CutterBindAdd("material.import", "Import Material", "", undefined);
    CutterBindAdd("material.export.all", "Export All Material", "", undefined);
    CutterBindAdd("mesh.import", "Import Mesh", "", undefined);
    CutterBindAdd("mesh.export.all", "Export All Meshes", "", undefined);
    CutterBindAdd("armature.import", "Replace Armature", "", undefined);
    CutterBindAdd("armature.export", "Export Armature", "", undefined);
    CutterBindAdd("locator.new", "New Locator", "", undefined);
    CutterBindAdd("locator.import", "Import Locator", "", undefined);
    CutterBindAdd("locator.export.all", "Export All Locator", "", undefined);
    CutterBindAdd("gameModel.new", "New Game Model", "", undefined);
    CutterBindAdd("layer.new", "New Layer", "", undefined);
    
    // Tools
    CutterBindAdd("tools.swizzle", "Swizzle Texture", "", undefined);
    
    // Viewport
    CutterBindAdd("viewport.camera.reset", "Reset Camera", "Home", undefined);
    CutterBindAdd("viewport.scene.reset", "Reset Lighting", "Shift+Home", undefined);
    CutterBindAdd("viewport.layers.reset", "Reset Layers", "Ctrl+Home", undefined);
    CutterBindAdd("viewport.save", "Save View as PNG", "F12", undefined);
    CutterBindAdd("uvViewer.export", "Export UVs", "", undefined);
    
    // Preview
    CutterBindAdd("preview.play.toggle", "Play/Pause Animation", "Space", undefined);
    CutterBindAdd("preview.record", "Record Animation", "", undefined);
    CutterBindAdd("preview.stop", "Stop Animation", "", undefined);
    CutterBindAdd("preview.frame.previous", "Previous Frame", "[", undefined);
    CutterBindAdd("preview.frame.next", "Next Frame", "]", undefined);
    CutterBindAdd("preview.open", "Open Animation", "");
    CutterBindAdd("preview.open.folder", "Open Animation Folder", "");
    CutterBindAdd("preview.clear", "Clear Animations", "");
    CutterBindAdd("preview.remove", "Remove Animation", "", undefined);
    
    // Protected
    CutterBindAdd("protected.copy", "Copy", "Ctrl+C", _emptyFunction);
    CutterBindAdd("protected.paste", "Paste", "Ctrl+V", _emptyFunction);
    CutterBindAdd("protected.cut", "Cut", "Ctrl+X", _emptyFunction);
}