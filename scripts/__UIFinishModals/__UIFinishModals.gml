// Feather disable all

function __UIFinishModals(_depth)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (_depth >= array_length(__modalStack))
        {
            return;
        }
        
        var _entry = __modalStack[_depth];
        var _modal = __modals[$ _entry.uid].modal;
        
        array_delete(__modalStack, _depth, 1);
        
        var _i = _depth;
        repeat (array_length(__modalStack) - _depth)
        {
            __modalStack[_i].pendingOpen = true;
            _i++;
        }
        
        if (_entry.opened)
        {
            __UICallMethod(_modal, _modal.deinit, _entry.args);
        }
        
        if (is_callable(_entry.callback))
        {
            _entry.callback(_entry.result, _entry.args);
        }
    }
}