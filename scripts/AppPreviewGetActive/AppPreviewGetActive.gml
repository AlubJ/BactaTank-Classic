// Feather disable all

function AppPreviewGetActive()
{
    static _system = __AppPreviewSystem();
    
    return _system.__active;
}