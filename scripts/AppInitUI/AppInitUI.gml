///
/// Initialise the user interface
///
function AppInitUI()
{
    UISetIdent(APP_NAME, APP_VERSION);
    
    UIModalAdd("modal.welcome", "Welcome", new AppWelcomeModal(), 640, 520, false, true);
    UIModalAdd("modal.newModel", "New Model", new AppNewModelModal(), 640, 520, true, true);
    UIModalAdd("modal.newProject", "New Project", new AppNewProjectModal(), 500, 192, true, true);
    UIModalAdd("modal.about", "About", new AppAboutModal(), 640, 520, true, true);
    UIModalAdd("modal.preferences", "Preferences", new AppPreferencesModal(), 640, 520, true, true);
    UIModalAdd("modal.exportModel", "Export Model", new AppExportModelModal(), 480, 0, true, true);
    UIModalAdd("modal.record", "Record Animation", new AppRecordModal(), 480, 0, true, true);
    UIModalAdd("modal.saveView", "Save View", new AppSaveViewModal(), 480, 0, true, true);
    UIModalAdd("modal.textureImport", "Import Texture", new AppTextureImportModal(), 480, 0, true, true);
    UIModalAdd("modal.swizzle", "Swizzle Texture", new AppSwizzleModal(), 480, 0, true, true);
    
    UIContextAdd("context.model");
    UIContextAddMenubar("context.model", AppMenuBar);
    UIContextAddWindow("context.model", new AppViewportWindow());
    UIContextAddWindow("context.model", new AppUVViewerWindow());
    UIContextAddWindow("context.model", new AppInspectorWindow());
    UIContextAddWindow("context.model", new AppSceneWindow());
    UIContextAddWindow("context.model", new AppModelWindow());
    UIContextAddWindow("context.model", new AppAnimationsWindow());
    UIContextAddWindow("context.model", new AppTimelineWindow());
    UIContextAddWindow("context.model", new AppHistoryWindow());
    
    UIContextAddWindow("context.model", new AppDebugWindow());
    
    UIContextMenuAdd("contextMenu.modelAttribute", new AppModelAttributeContextMenu(), false);
    UIContextMenuAdd("contextMenu.animation", new AppAnimationContextMenu(), false);
    
    UIContextSetLayout("context.model", function (_dock, _width, _height, _win)
    {
        var _rows = UIDockSplit(_dock, ImGuiDir.Down, 0.20);
        var _bottom = _rows[0];
        var _top = _rows[1];
        
        var _split = UIDockSplit(_top, ImGuiDir.Left, 0.25);
        var _left = _split[0];
        var _remaining = _split[1];
        
        var _split2 = UIDockSplit(_remaining, ImGuiDir.Right, 1 / 3);
        var _right = _split2[0];
        var _centre = _split2[1];
        
        var _split3 = UIDockSplit(_bottom, ImGuiDir.Left, 0.25);
        var _bottomLeft = _split3[0];
        var _bottomRight = _split3[1];
        
        ImGuiDockBuilderDockWindow(_win[$ "window.model"].getName(), _left);
        ImGuiDockBuilderDockWindow(_win[$ "window.viewport"].getName(), _centre);
        ImGuiDockBuilderDockWindow(_win[$ "window.uvViewer"].getName(), _centre);
        ImGuiDockBuilderDockWindow(_win[$ "window.scene"].getName(), _right);
        ImGuiDockBuilderDockWindow(_win[$ "window.inspector"].getName(), _right);
        ImGuiDockBuilderDockWindow(_win[$ "window.animations"].getName(), _bottomLeft);
        ImGuiDockBuilderDockWindow(_win[$ "window.timeline"].getName(), _bottomRight);
    });
    
    AppInitDebug();
    UIBegin();
    
    UIDropSetSource(__AppDropSource);
    UIDropSetFallback(__AppDropFallback);
    
    PaneDropEnable();
    PaneDropFilter([ "ghg", "gsc", "dds", "png", "bmat", "bloc", "barm", "bmesh", "bmodel", "an3", "bsa" ]);
}