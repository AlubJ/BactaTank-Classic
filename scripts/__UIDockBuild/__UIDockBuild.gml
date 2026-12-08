function __UIDockBuild(_context, _dockId, _width, _height)
{
    var _i = 0;
    repeat (array_length(_context.windows))
    {
        var _window = _context.windows[_i];
        
        __UIWindowSetOpen(_window, _window.defaultOpen);
        
        _i++;
    }
    
    ImGuiDockBuilderRemoveNode(_dockId);
    ImGuiDockBuilderAddNode(_dockId, UI_DOCKNODE_FLAG_DOCKSPACE);
    ImGuiDockBuilderSetNodeSize(_dockId, _width, _height);
    
    _context.layout(_dockId, _width, _height, _context.windowsByUid);
    
    ImGuiDockBuilderFinish(_dockId);
}