// Feather disable all

function AppModelImport(_path, _template = false)
{
    var _buffer = buffer_load(_path);
    
    if (_buffer == -1)
    {
        UIMessage($"Couldn't import model", $"Couldn't read {StashFilenameName(_path)}.");
        return false;
    }
    
    var _state = {
        importer: new BactaNU20Importer(_buffer),
        buffer: _buffer,
        path: _path,
        template: _template,
    };
    
    var _steps = _state.importer.GetSteps();
    
    array_push(_steps, CalicoStepUploadMeshes(method(_state, function ()
    {
        return importer.GetModelInProgress();
    })));
    
    array_push(_steps, CalicoStepUploadTextures(method(_state, function ()
    {
        return importer.GetModelInProgress();
    })));
    
    return CmdrTaskStart($"Importing {StashFilenameName(_path)}", _steps, {
        cancellable: true,
        onFinish: method(_state, function (_success, _error = "")
        {
            if (_success)
            {
                var _path = template ? "" : path;
                
                BactaModelSet(importer.GetModel(), _path);
                BactaModelSetExportTarget(_path, BactaModelGetVersion());
                
                if (!template)
                {
                    AppRecentFileAdd(path);
                }
                
                UIModalCloseAll();
                UIContextSet("context.model");
                
                AppAlertsShow("Import warnings", BactaAlertsCollect());
                AppSelectionClear();
            }
            else if (_error != "" || importer.GetError() != "")
            {
                BactaAlertsClear();
                UIError($"Couldn't import model", (_error != "") ? _error : importer.GetError());
            }
            else
            {
                BactaAlertsClear();
            }
            
            importer.Destroy();
            buffer_delete(buffer);
        })
    });
}