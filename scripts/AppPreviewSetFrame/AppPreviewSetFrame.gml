// Feather disable all

function AppPreviewSetFrame(_frame)
{
    static _system = __AppPreviewSystem();
    
    _system.__frame = clamp(_frame, 0, max(0, AppPreviewGetLength() - 1));
    _system.__stopped = false;
}