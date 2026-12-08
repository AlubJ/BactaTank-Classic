// Feather disable all

function AppPreviewGetLength()
{
    static _system = __AppPreviewSystem();
    
    var _entry = _system.__active;
    
    if (_entry == undefined)
    {
        return 0;
    }
    
    var _length = 0;
    
    if (_entry.animation != undefined)
    {
        _length = max(_length, _entry.animation.playbackFrameCount);
    }
    
    if (_entry.blend != undefined)
    {
        _length = max(_length, _entry.blend.frameCount);
    }
    
    return _length;
}