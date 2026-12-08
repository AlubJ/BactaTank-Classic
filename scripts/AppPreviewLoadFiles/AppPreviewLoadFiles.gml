// Feather disable all

function AppPreviewLoadFiles(_paths, _title = "Opening animations")
{
    if (array_length(_paths) == 0)
    {
        return false;
    }
    
    var _state = {
        paths: _paths,
        cursor: 0,
        failed: [  ],
    };
    
    var _step = {
        label: "Reading animations",
        run: method(_state, function ()
        {
            var _count = array_length(paths);
            
            if (cursor >= _count)
            {
                return true;
            }
            
            var _path = paths[cursor];
            
            CmdrTaskSetDescription($"Reading {filename_name(_path)}");
            
            try
            {
                __AppPreviewRead(_path);
            }
            catch (_e)
            {
                array_push(failed, $"{filename_name(_path)}: {_e[$ "message"] ?? string(_e)}");
            }
            
            cursor++;
            
            return (cursor >= _count) ? true : (cursor / _count);
        }),
    };
    
    return CmdrTaskStart(_title, [ _step ], {
        cancellable: true,
        onFinish: method(_state, function (_success, _error = "")
        {
            __AppPreviewSort();
            AppAlertsShow("Animation warnings", BactaAlertsCollect());
            
            if (_error != "")
            {
                UIError("Couldn't open animations", _error);
            }
            else if (array_length(failed) > 0)
            {
                UIMessage("Some animations couldn't be opened", string_join_ext("\n", failed));
            }
        }),
    });
}