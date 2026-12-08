// Feather disable all

///
/// Add a new workspace
///
/// @param {String} context The name of the context it sits in
/// @param {Struct.UIWindow} window
function UIContextAddWindow(_context, _window)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__contexts, _context))
        {
            __UIWarn($"Context `{_context}` does not exist");
            return;
        }
        
        var _ctx = __contexts[$ _context];
        
        if (variable_struct_exists(_ctx.windowsByUid, _window.uid))
        {
            __UIWarn($"Window `{_window.uid}` is already in context `{_context}`");
            return;
        }
        
        array_push(_ctx.windows, _window);
        _ctx.windowsByUid[$ _window.uid] = _window;
    }
}