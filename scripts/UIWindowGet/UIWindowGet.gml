// Feather disable all

function UIWindowGet(_context, _uid)
{
    static _system = __UISystem();
    
    var _ctx = _system.__contexts[$ _context];
    
    return (_ctx == undefined) ? undefined : _ctx.windowsByUid[$ _uid];
}