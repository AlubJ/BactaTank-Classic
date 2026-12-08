// Feather disable all

function UIWindowSetOpen(_context, _uid, _open)
{
    static _system = __UISystem();
    
    var _ctx = _system.__contexts[$ _context];
    var _window = (_ctx == undefined) ? undefined : _ctx.windowsByUid[$ _uid];
    
    if (_window == undefined)
    {
        __UIWarn($"Window `{_uid}` does not exist in context `{_context}`.");
        return;
    }
    
    __UIWindowSetOpen(_window, _open);
}