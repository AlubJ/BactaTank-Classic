// Feather disable all

function __UIContextWindows(_context)
{
    static _system = __UISystem();
    
    var _focused = undefined;
    
    for (var _i = 0; _i < array_length(_context.windows); _i++)
    {
        var _window = _context.windows[_i];
        
        if (!_window.open) continue;
        
        if (!_window.__initialised)
        {
            _window.__initialised = true;
            _window.init();
        }
        
        if (_window.size != undefined)
        {
            ImGuiSetNextWindowSize(_window.size[0], _window.size[1], ImGuiCond.FirstUseEver);
        }
        
        var _result = ImGuiBegin(_window.getName(), true, _window.flags, ImGuiReturnMask.Both);
        
        if ((_result & ImGuiReturnMask.Pointer) == 0)
        {
            // Closed with the X button
            __UIWindowSetOpen(_window, false);
            _window.visible = false;
        }
        else
        {
            _window.visible = ((_result & ImGuiReturnMask.Return) != 0);
            
            if (_window.visible)
            {
                _window.render(ImGuiGetContentRegionAvailX(), ImGuiGetContentRegionAvailY());
                
                if (ImGuiIsWindowFocused(ImGuiFocusedFlags.ChildWindows))
                {
                    _focused = _window;
                }
            }
        }
        
        ImGuiEnd();
    }
    
    if (_focused != undefined)
    {
        _system.__activeWindow = _focused;
    }
    
    if (_system.__activeWindow != undefined && !_system.__activeWindow.open)
    {
        _system.__activeWindow = undefined;
    }
}