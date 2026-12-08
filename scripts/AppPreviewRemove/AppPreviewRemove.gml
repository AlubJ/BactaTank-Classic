// Feather disable all

function AppPreviewRemove(_entry)
{
    static _system = __AppPreviewSystem();
    
    var _index = array_get_index(_system.__entries, _entry);
    
    if (_index < 0)
    {
        return;
    }
    
    array_delete(_system.__entries, _index, 1);
    
    var _active = _system.__active;
    
    if (_active == undefined)
    {
        return;
    }
    
    var _animation = (_active.animation == _entry.animation) ? undefined : _active.animation;
    var _blend = (_active.blend == _entry.blend) ? undefined : _active.blend;
    
    if (_animation != _active.animation || _blend != _active.blend)
    {
        __AppPreviewSetSelection(_animation, _blend, false);
    }
}