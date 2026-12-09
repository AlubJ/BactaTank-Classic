// Feather disable all

function AppTextureExport(_jobs)
{
    var _state = {
        jobs: _jobs,
        cursor: 0,
        error: "",
    };
    
    var _step = method(_state, function ()
    {
        var _start = get_timer();
        
        repeat (array_length(jobs) - cursor)
        {
            var _job = jobs[cursor];
            
            if (string_lower(StashFilenameExt(_job.path)) == ".png")
            {
                var _tt = TextureToolsCreate();
                var _png = (_tt != -1 && TextureToolsLoad(_tt, _job.texture.data)) ? TextureToolsGetPNG(_tt) : -1;
                
                if (_tt != -1)
                {
                    TextureToolsDestroy(_tt);
                }
                
                if (_png == -1)
                {
                    error = $"Couldn't convert {StashFilenameName(_job.path)} to PNG.";
                    return false;
                }
                
                buffer_save(_png, _job.path);
                buffer_delete(_png);
                
                _job.texture.importOptions = new BactaTextureImportOptions().FromTexture(_job.texture);
            }
            else
            {
                buffer_save(_job.texture.data, _job.path);
                
                _job.texture.importOptions = undefined;
            }
            
            _job.texture.path = _job.path;
            
            cursor++;
            
            if ((get_timer() - _start) > CMDR_TASK_BUDGET_MS * 1000)
            {
                break;
            }
        }
        
        return (cursor < array_length(jobs)) ? cursor / array_length(jobs) : true;
    });
    
    var _title = (array_length(_jobs) == 1) ? $"Exporting {StashFilenameName(_jobs[0].path)}" : $"Exporting {array_length(_jobs)} textures";
    
    return CmdrTaskStart(_title, [ { label: "Writing", run: _step } ], {
        cancellable: true,
        onFinish: method(_state, function (_success)
        {
            if (!_success && error != "")
            {
                UIMessage("Couldn't export textures", error);
            }
        })
    });
}