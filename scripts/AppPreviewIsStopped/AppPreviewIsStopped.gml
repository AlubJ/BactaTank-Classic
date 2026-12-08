// Feather disable all

function AppPreviewIsStopped()
{
    static _system = __AppPreviewSystem();
    
    return _system.__stopped;
}