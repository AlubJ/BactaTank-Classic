// Feather disable all

function AppPreviewStop()
{
    static _system = __AppPreviewSystem();
    
    _system.__playing = false;
    _system.__frame = 0;
    _system.__stopped = true;
}