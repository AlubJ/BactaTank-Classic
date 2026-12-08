// Feather disable all

function AppModelSave(_path)
{
    var _model = BactaModelGet();
    
    if (_model == undefined || !AppModelIsEditable())
    {
        return false;
    }
    
    var _state = {
        model: _model,
        path: _path,
        buffer: undefined,
        error: "",
    };
    
    var _steps = [
        {
            label: "Packing model", run: method(_state, function ()
            {
                try
                {
                    buffer = BactaModelSerialize(model, {
                        exportPath: BactaModelGetExportPath(),
                        exportVersion: BactaModelGetExportVersion(),
                    });
                    
                    return true;
                }
                catch (_e)
                {
                    error = __BactaFormatError(_e);
                    return false;
                }
            })
        },
        {
            label: "Writing file", run: method(_state, function ()
            {
                buffer_save(buffer, path);
                
                if (!file_exists(path))
                {
                    error = $"Couldn't write {StashFilenameName(path)}.";
                    return false;
                }
                
                return true;
            })
        },
    ];
    
    return CmdrTaskStart($"Saving {StashFilenameName(_path)}", _steps, {
        cancellable: false,
        onFinish: method(_state, function (_success, _error = "")
        {
            if (_success && BactaModelGet() == model)
            {
                BactaModelMarkSaved(path, model.GetVersion());
                AppRecentFileAdd(path);
            }
            else if (error != "" || _error != "")
            {
                UIError("Couldn't save model", (error != "") ? error : _error);
            }
            
            if (buffer != undefined && buffer_exists(buffer))
            {
                buffer_delete(buffer);
            }
        })
    });
}