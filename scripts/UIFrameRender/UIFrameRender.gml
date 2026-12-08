// Feather disable all

/// 
/// Render the UI frame
///
function UIFrameRender()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _menuBarHeight = ImGuiGetFrameHeight();
        
        if (ImGuiBeginMainMenuBar())
        {
            if (__currentContext != undefined)
            {
                var _context = __contexts[$ __currentContext];
                
                if (is_callable(_context.menuBar))
                {
                    _context.menuBar();
                }
                
                __UIWindowMenu(_context);
                __UIHelpMenu();
            }
            
            var _ident = "";
            
            if (__appName != "")
            {
                _ident += __appName + " | ";
            }
            
            if (__version != "")
            {
                _ident += __version;
            }
            
            ImGuiSetCursorPos(PaneGetWidth() - ImGuiCalcTextWidth(_ident) - 8, 0);
            ImGuiText(_ident);
            
            ImGuiEndMainMenuBar();
        }
        
        if (__currentContext != undefined)
        {
            var _context = __contexts[$ __currentContext];
            
            __UIDockHost(_context, _menuBarHeight, PaneGetWidth(), PaneGetHeight() - _menuBarHeight);
            __UIContextWindows(_context);
        }
        
        if (array_length(__modalStack) == 0)
        {
            __UIRenderContextMenu();
        }
        
        __UIApplyModalQueue();
        __UIRenderModals(0);
        __modalOpen = (array_length(__modalStack) > 0);
        
        __UIUpdateShortcuts();
    }
}