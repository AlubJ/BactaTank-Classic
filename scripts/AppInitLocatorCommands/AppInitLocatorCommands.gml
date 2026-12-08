function AppInitLocatorCommands()
{
    static _options = { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false };
    
    CmdrCommandAdd("locator.add", function (_locators, _index = -1)
    {
        var _model = BactaModelGet();
        var _at = (_index < 0) ? _model.GetLocatorCount() : _index;
        var _mementos = [  ];
        
        var _i = 0;
        repeat (array_length(_locators))
        {
            array_push(_mementos, AppMementoList(method(_model, _model.RemoveLocator), method(_model, _model.RestoreLocator), _at + _i, _locators[_i], "model:locator:", ""));
            _i++;
        }
        
        return AppMementoGroup(_mementos);
    }, _options);
    
    CmdrCommandAdd("locator.new", function ()
    {
        var _model = BactaModelGet();
        
        if (_model.GetBoneCount() == 0)
        {
            UIMessage("Couldn't add locator", "This model has no bones to attach a locator to.");
            return undefined;
        }
        
        var _locator = new BactaLocator();
        _locator.name = $"locator{_model.GetLocatorCount()}";
        _locator.bone = 0;
        
        CmdrCommandRun("locator.add", [ [ _locator ] ]);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("locator.import", function (_path = undefined, _index = -1)
    {
        _path ??= StashDialogOpen("Import Locator", [ "bloc" ]);
        
        var _paths = is_array(_path) ? _path : [ _path ];
        var _locators = [  ];
        
        var _i = 0;
        repeat (array_length(_paths))
        {
            if (_paths[_i] != "")
            {
                var _locator = AppLocatorLoad(_paths[_i]);
                
                if (_locator != undefined)
                {
                    array_push(_locators, _locator);
                }
            }
            
            _i++;
        }
        
        if (array_length(_locators) > 0)
        {
            CmdrCommandRun("locator.add", [ _locators, _index ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("locator.duplicate", function (_index)
    {
        var _locator = BactaModelGet().GetLocator(_index);
        
        if (_locator != undefined)
        {
            CmdrCommandRun("locator.add", [ [ _locator.Clone() ], _index + 1 ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("locator.export", function (_index)
    {
        var _model = BactaModelGet();
        var _locator = _model.GetLocator(_index);
        
        if (_locator == undefined)
        {
            return undefined;
        }
        
        var _path = StashDialogSave("Export Locator", [ "bloc" ], ((_locator.name != "") ? _locator.name : $"locator{_index}") + ".bloc");
        
        if (_path != "")
        {
            _locator.Save(_index);
            _locator.path = _path;
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("locator.export.all", function (_indices = undefined)
    {
        var _model = BactaModelGet();
        
        _indices ??= AppIndexRange(_model.GetLocatorCount());
        
        if (array_length(_indices) == 0)
        {
            return undefined;
        }
        
        var _path = StashDialogSave("Export Locators", [ "bloc" ], $"locator{_indices[0]}.bloc");
        
        if (_path == "")
        {
            return undefined;
        }
        
        var _directory = StashFilenameDir(_path) + "/";
        var _extension = StashFilenameExt(_path);
        var _jobs = [  ];
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            var _locator = _model.GetLocator(_indices[_i]);
            
            if (_locator != undefined)
            {
                array_push(_jobs, { locator: _locator, path: $"{_directory}locator{_indices[_i]}{_extension}" });
            }
            
            _i++;
        }
        
        AppExportTask("Exporting locators", _jobs, function (_job)
        {
            _job.locator.Save(_job.path);
            _job.locator.path = _job.path;
        });
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("locator.remove", function (_index)
    {
        var _model = BactaModelGet();
        var _indices = is_array(_index) ? _index : [ _index ];
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            if (_model.GetLocator(_indices[_i]) == undefined)
            {
                return undefined;
            }
            
            _i++;
        }
        
        return AppMementoListMany(method(_model, _model.RemoveLocator), method(_model, _model.RestoreLocator), _indices, "model:locator:", AppSelectionNeighbour("locator"), function (_locator)
        {
            _locator.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("locator.move", function (_from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetLocator(_from) == undefined || _model.GetLocator(_to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method({ model: _model }, function (_from, _to)
        {
            model.MoveLocator(_from, _to);
        }), _from, _to, "model:locator:");
    }, _options);
    
    CmdrCommandAdd("locator.set", function (_index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _locator = _model.GetLocator(_index);
        
        if (_locator == undefined)
        {
            return undefined;
        }
        
        return AppMementoSet(_locator, method({ model: _model, index: _index }, function (_values)
        {
            return model.SetLocatorValues(index, _values);
        }), _values, _old, $"model:locator:{_index}");
    }, _options);
    
    CmdrCommandAdd("locator.replace.file", function (_index, _path = undefined)
    {
        if (BactaModelGet().GetLocator(_index) == undefined)
        {
            return undefined;
        }
        
        _path ??= StashDialogOpen("Replace Locator", [ "bloc" ]);
        
        if (_path == "")
        {
            return undefined;
        }
        
        var _locator = AppLocatorLoad(_path);
        
        if (_locator != undefined)
        {
            CmdrCommandRun("locator.replace", [ _index, _locator ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("locator.replace", function (_index, _locator)
    {
        var _model = BactaModelGet();
        
        if (_model.GetLocator(_index) == undefined)
        {
            return undefined;
        }
        
        return AppMementoReplace(method({ model: _model, index: _index }, function (_locator)
        {
            return model.ReplaceLocator(index, _locator);
        }), _locator, $"model:locator:{_index}");
    }, _options);
}