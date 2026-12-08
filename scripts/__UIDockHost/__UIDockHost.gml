// Feather disable all

#macro UI_DOCKNODE_FLAG_DOCKSPACE (1 << 10)

function __UIDockHost(_context, _y, _width, _height)
{
    var _dockId = ImGuiGetID($"UIDockSpace_{_context.name}");
    
    var _flags = ImGuiWindowFlags.NoDocking | ImGuiWindowFlags.NoTitleBar | ImGuiWindowFlags.NoCollapse
               | ImGuiWindowFlags.NoResize | ImGuiWindowFlags.NoMove | ImGuiWindowFlags.NoSavedSettings
               | ImGuiWindowFlags.NoBringToFrontOnFocus | ImGuiWindowFlags.NoNavFocus;
    
    ImGuiSetNextWindowPos(0, _y, ImGuiCond.Always);
    ImGuiSetNextWindowSize(_width, _height, ImGuiCond.Always);
    
    ImGuiPushStyleVar(ImGuiStyleVar.WindowRounding, 0);
    ImGuiPushStyleVar(ImGuiStyleVar.WindowBorderSize, 0);
    ImGuiPushStyleVar(ImGuiStyleVar.WindowPadding, 0, 0);
    
    var _visible = ImGuiBegin($"##UIDockHost_{_context.name}", undefined, _flags);
    
    ImGuiPopStyleVar(3);
    
    if (_visible)
    {
        var _build = _context.layoutReset;
        
        if (!_context.layoutChecked)
        {
            _context.layoutChecked = true;
            
            if (!__UIDockNodeExists(_dockId))
            {
                _build = true;
            }
        }
        
        if (_build)
        {
            _context.layoutReset = false;
            
            if (is_callable(_context.layout))
            {
                __UIDockBuild(_context, _dockId, _width, _height);
            }
        }
        
        ImGuiDockSpace(_dockId, 0, 0, ImGuiDockNodeFlags.None);
    }
    
    ImGuiEnd();
    
    return _dockId;
}