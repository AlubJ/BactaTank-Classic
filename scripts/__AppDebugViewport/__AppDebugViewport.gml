function __AppDebugViewport()
{
    var _viewport = UIWindowGet("context.model", "window.viewport");
    
    if (_viewport == undefined || !_viewport.__initialised)
    {
        ImGuiTextDisabled("The viewport isn't open.");
        return;
    }
    
    var _renderer = _viewport.GetRenderer();
    var _total = _renderer.GetStaticCount();
    var _culled = _renderer.GetCulledCount();
    
    __AppDebugValues("##viewport", {
        entries: _total,
        culled: _culled,
        drawn: _total - _culled,
        culledPercent: (_total > 0) ? string_format(_culled / _total * 100, 0, 1) + "%" : "-",
    }, [ "entries", "culled", "drawn", "culledPercent" ]);
}