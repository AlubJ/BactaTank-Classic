// Feather disable all

function AppRecentFilesLoad()
{
    static _system = __AppSystem();
    
    var _file = StashDirectoryGetSave() + "recents.json";
    
    with (_system)
    {
        __recentFiles = [  ];
        
        if (!StashFileExists(_file))
        {
            return;
        }
        
        var _buffer = buffer_load(_file);
        
        if (_buffer == -1)
        {
            return;
        }
        
        var _data = undefined;
        
        try
        {
            _data = json_parse(buffer_read(_buffer, buffer_text));
        }
        catch (_e)
        {
            __AppTrace($"Couldn't read recent files: {_e.message}");
        }
        
        buffer_delete(_buffer);
        
        if (!is_array(_data))
        {
            return;
        }
        
        var _i = 0;
        repeat (array_length(_data))
        {
            var _entry = _data[_i];
            var _path = is_struct(_entry) ? _entry[$ "path"] : _entry;
            
            if (is_string(_path) && _path != "" && !array_contains(__recentFiles, _path) && StashFileExists(_path))
            {
                array_push(__recentFiles, _path);
            }
            
            _i++;
        }
        
        if (array_length(__recentFiles) > APP_RECENT_FILES_MAX)
        {
            array_resize(__recentFiles, APP_RECENT_FILES_MAX);
        }
    }
}