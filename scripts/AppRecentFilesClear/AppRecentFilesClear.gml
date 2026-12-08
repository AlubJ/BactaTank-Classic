// Feather disable all

function AppRecentFilesClear()
{
    static _system = __AppSystem();
    
    array_resize(_system.__recentFiles, 0);
    AppRecentFilesSave();
}