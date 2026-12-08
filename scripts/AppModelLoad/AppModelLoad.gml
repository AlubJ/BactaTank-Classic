// Feather disable all

function AppModelLoad(_path, _template = false, _recovery = false)
{
    var _state = {
        path: _path,
        template: _template,
        recovery: _recovery,
        model: undefined,
        extra: {  },
        error: "",
    };
    
    var _steps = [
        {
            label: "Reading model", run: method(_state, function ()
            {
                var _buffer = buffer_load(path);
                
                if (_buffer == -1)
                {
                    error = $"Couldn't read {StashFilenameName(path)}.";
                    return false;
                }
                
                try
                {
                    var _result = BactaModelDeserialize(_buffer);
                    model = _result.model;
                    extra = _result.extra;
                }
                catch (_e)
                {
                    error = __BactaFormatError(_e);
                }
                
                buffer_delete(_buffer);
                
                return (error == "");
            })
        },
    ];
    
    array_push(_steps, CalicoStepUploadMeshes(method(_state, function ()
    {
        return model;
    })));
    
    array_push(_steps, CalicoStepUploadTextures(method(_state, function ()
    {
        return model;
    })));
    
    return CmdrTaskStart($"Opening {StashFilenameName(_path)}", _steps, {
        cancellable: true,
        onFinish: method(_state, function (_success, _error = "")
        {
            if (recovery)
            {
                file_delete(path);
            }
            
            if (_success)
            {
                BactaModelSet(model, (template || recovery) ? "" : path);
                BactaModelSetExportTarget(template ? "" : (extra[$ "exportPath"] ?? ""), extra[$ "exportVersion"] ?? model.GetVersion());
                
                if (recovery)
                {
                    BactaModelMarkUnsaved();
                }
                else if (!template)
                {
                    AppRecentFileAdd(path);
                }
                
                UIModalCloseAll();
                UIContextSet("context.model");
                
                AppAlertsShow("Open warnings", BactaAlertsCollect());
                AppSelectionClear();
                return;
            }
            
            if (model != undefined)
            {
                model.Destroy();
            }
            
            BactaAlertsClear();
            
            if (error != "" || _error != "")
            {
                UIError("Couldn't open model", (error != "") ? error : _error);
            }
        })
    });
}