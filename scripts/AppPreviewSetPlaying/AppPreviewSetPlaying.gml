// Feather disable all

function AppPreviewSetPlaying(_playing)
{
    static _system = __AppPreviewSystem();
    
    _system.__playing = _playing && (_system.__active != undefined);
    
    if (_system.__playing)
    {
        _system.__stopped = false;
    }
}