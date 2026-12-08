// Feather disable all

function AppRecentFilesGetCount()
{
    static _system = __AppSystem();
    
    return array_length(_system.__recentFiles);
}