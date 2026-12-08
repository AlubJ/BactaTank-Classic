// Feather disable all

function AppPreviewGetFps()
{
    static _system = __AppPreviewSystem();
    
    return _system.__fps;
}