// Feather disable all

function AppModelExport(_path, _version)
{
    var _model = BactaModelGet();
    
    if (_model == undefined)
    {
        return false;
    }
    
    var _issues = array_concat(BactaModelValidate(_model), BactaModelValidateVersion(_model, _version));
    var _blocking = [  ];
    var _notes = [  ];
    
    var _i = 0;
    repeat (array_length(_issues))
    {
        array_push((_issues[_i].severity == BACTA_ISSUE_NOTE) ? _notes : _blocking, _issues[_i]);
        _i++;
    }
    
    if (array_length(_blocking) > 0)
    {
        UIMessage("Couldn't export model", $"Issues:\n\n{AppIssuesText(_blocking)}");
        return false;
    }
    
    BactaAlertsClear();
    
    var _noteMessages = [  ];
    
    _i = 0;
    repeat (array_length(_notes))
    {
        array_push(_noteMessages, _notes[_i].message);
        _i++;
    }
    
    var _state = {
        exporter: new BactaNU20Exporter(_model, _version),
        model: _model,
        path: _path,
        version: _version,
        revision: BactaModelGetRevision(),
        notes: _noteMessages,
    };
    
    return CmdrTaskStart($"Exporting {StashFilenameName(_path)}", _state.exporter.GetSteps(), {
        cancellable: true,
        onFinish: method(_state, function (_success)
        {
            if (_success && BactaModelGet() == model)
            {
                var _buffer = exporter.GetBuffer();
                buffer_save(_buffer, path);
                buffer_delete(_buffer);
                
                BactaModelSetExportTarget(path, version);
                AppRecentFileAdd(path);
                
                AppAlertsShow("Export warnings", array_concat(notes, BactaAlertsCollect()));
            }
            else if (exporter.GetError() != "")
            {
                BactaAlertsClear();
                UIError("Couldn't export model", exporter.GetError());
            }
            else
            {
                BactaAlertsClear();
            }
            
            exporter.Destroy();
        })
    });
}