function AppInitViewportCommands()
{
    static _options = { allowDuringTask: true };
    
    CmdrCommandAdd("viewport.camera.reset", function (_viewport = UIWindowGetActive())
    {
        if (is_instanceof(_viewport, AppViewportWindow))
        {
            _viewport.ResetCamera();
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("viewport.scene.reset", function (_viewport = UIWindowGetActive())
    {
        if (is_instanceof(_viewport, AppViewportWindow))
        {
            _viewport.ResetScene();
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("viewport.save", function (_viewport = UIWindowGetActive())
    {
        if (is_instanceof(_viewport, AppViewportWindow))
        {
            _viewport.SaveImage();
        }
        
        return undefined;
    }, { allowDuringTask: false });
    
    CmdrCommandAdd("viewport.layers.reset", function (_viewport = UIWindowGetActive())
    {
        if (is_instanceof(_viewport, AppViewportWindow))
        {
            _viewport.ResetLayers();
        }
        
        return undefined;
    }, { allowDuringTask: false });
    
    CmdrCommandAdd("uvViewer.export", function (_window = UIWindowGet("context.model", "window.uvViewer"))
    {
        if (is_instanceof(_window, AppUVViewerWindow))
        {
            _window.Export();
        }
        
        return undefined;
    }, { allowDuringTask: false });
}