// Feather disable all

function AppRecentFileRemove(_path)
{
    static _system = __AppSystem();
    
    with (_system)
    {
        var _index = array_get_index(__recentFiles, _path);
        
        if (_index < 0)
        {
            return;
        }
        
        array_delete(__recentFiles, _index, 1);
    }
    
    AppRecentFilesSave();
}