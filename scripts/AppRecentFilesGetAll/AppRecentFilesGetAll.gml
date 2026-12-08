// Feather disable all

function AppRecentFilesGetAll()
{
    static _system = __AppSystem();
    
    return _system.__recentFiles;
}