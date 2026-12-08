// Feather disable all

function AppPreviewIsPlaying()
{
    static _system = __AppPreviewSystem();
    
    return _system.__playing;
}