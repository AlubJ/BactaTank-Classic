// Feather disable all

function AppPreviewSetFps(_fps)
{
    static _system = __AppPreviewSystem();
    
    _system.__fps = clamp(_fps, 1, 60);
}