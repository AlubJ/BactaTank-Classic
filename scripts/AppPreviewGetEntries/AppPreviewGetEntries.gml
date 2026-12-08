// Feather disable all

function AppPreviewGetEntries()
{
    static _system = __AppPreviewSystem();
    
    return _system.__entries;
}