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
        __imGuiContext.FrameStart(window_mouse_get_x(), window_mouse_get_y(), _cursor == undefined);
        
        __UIDropBegin();
        
        if (_cursor != undefined)
        {
            PaneSetCursor(_cursor);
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