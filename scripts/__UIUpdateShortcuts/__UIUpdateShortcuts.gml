function __UIUpdateShortcuts()
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (__captureId != undefined && __captureFrame != ImGuiGetFrameCount())
        {
            __captureId = undefined;
        }
        
        var _window = __activeWindow;
        var _scope = (_window != undefined) ? _window.__shortcutScope : undefined;
        
        if (CutterScopeGet() != _scope)
        {
            CutterScopeSet(_scope);
        }
        
        var _enabled = !__modalOpen && !ImGuiIsAnyItemActive() && __captureId == undefined;
        
        if (CutterEnabledGet() != _enabled)
        {
            CutterEnabledSet(_enabled);
        }
    }
}