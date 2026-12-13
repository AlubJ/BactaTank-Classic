// Feather disable all

/// 
/// Begin a UI frame
///
function UIFrameBegin()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _cursor = __cursorOverride ?? __cursorFrame;
        __cursorFrame = undefined;
        
        if (__layoutPending != undefined)
        {
            ImGuiLoadIniSettingsFromMemory(__layoutPending);
            __layoutPending = undefined;
        }
        
        __imGuiContext.SetRegion(0, 0, PaneGetWidth(), PaneGetHeight());
        __imGuiContext.FrameStart(window_mouse_get_x(), window_mouse_get_y(), false);
        
        __UIDropBegin();
        
        var _mouseX = window_mouse_get_x();
        var _mouseY = window_mouse_get_y();
        
        if (_mouseX >= 0 && _mouseY >= 0 && _mouseX < window_get_width() && _mouseY < window_get_height())
        {
            PaneSetCursor(_cursor ?? __imGuiContext.GetCursor());
        }
        
        if (__pendingTheme != undefined)
        {
            __UIApplyTheme(__pendingTheme);
            __pendingTheme = undefined;
        }
        
        if (__themeFont != undefined)
        {
            ImGuiPushFont(__themeFont);
            __fontPushed = true;
        }
    }
}