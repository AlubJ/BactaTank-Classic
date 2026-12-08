function __AppPreviewSetSelection(_animation, _blend, _restart)
{
    static _system = __AppPreviewSystem();
    
    if (_animation == undefined && _blend == undefined)
    {
        _system.__active = undefined;
        _system.__frame = 0;
        _system.__playing = false;
        _system.__stopped = false;
        return;
    }
    
    var _name = (_animation != undefined) ? __AppPreviewName(_animation.name) : __AppPreviewName(_blend.name);
    
    _system.__active = { name: _name, animation: _animation, blend: _blend };
    _system.__stopped = false;
    
    if (_restart)
    {
        _system.__frame = 0;
        _system.__playing = true;
    }
    else
    {
        _system.__frame = clamp(_system.__frame, 0, max(0, AppPreviewGetLength() - 1));
    }
}