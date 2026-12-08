// Feather disable all

function AppExportTask(_title, _jobs, _save)
{
    if (array_length(_jobs) == 0)
    {
        return false;
    }
    
    var _state = {
        jobs: _jobs,
        save: _save,
        cursor: 0,
        failed: [  ],
    };
    
    var _step = {
        label: "Exporting",
        run: method(_state, function ()
        {
            var _count = array_length(jobs);
            
            if (cursor >= _count)
            {
                return true;
            }
            
            var _job = jobs[cursor];
            
            CmdrTaskSetDescription($"Writing {filename_name(_job.path)}");
            
            try
            {
                save(_job);
            }
            catch (_e)
            {
                array_push(failed, $"{filename_name(_job.path)}: {_e[$ "message"] ?? string(_e)}");
            }
            
            cursor++;
            
            return (cursor >= _count) ? true : (cursor / _count);
        }),
    };
    
    return CmdrTaskStart(_title, [ _step ], {
        cancellable: true,
        onFinish: method(_state, function (_success, _error = "")
        {
            if (_error != "")
            {
                UIError("Export failed", _error);
            }
            else if (array_length(failed) > 0)
            {
                UIMessage("Some files couldn't be exported", string_join_ext("\n", failed));
            }
        }),
    });
}