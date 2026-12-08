// Feather disable all

function AppRecentFileAdd(_path)
{
    static _system = __AppSystem();
    
    with (_system)
    {
        var _index = array_get_index(__recentFiles, _path);
        
        if (_index >= 0)
        {
            array_delete(__recentFiles, _index, 1);
        }
        
        array_insert(__recentFiles, 0, _path);
        
        if (array_length(__recentFiles) > APP_RECENT_FILES_MAX)
        {
            array_resize(__recentFiles, APP_RECENT_FILES_MAX);
        }
    }
    
    AppRecentFilesSave();
}