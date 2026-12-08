function AppInitMaterialCommands()
{
    static _options = { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false };
    
    CmdrCommandAdd("material.add", function (_material, _index = -1)
    {
        var _model = BactaModelGet();
        var _at = (_index < 0) ? _model.GetMaterialCount() : _index;
        
        return AppMementoList(method(_model, _model.RemoveMaterial), method(_model, _model.RestoreMaterial), _at, _material, "model:material:", "", function (_material)
        {
            _material.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("material.new", function ()
    {
        var _material = new BactaMaterial();
        _material.name = _material.Describe();
        
        CmdrCommandRun("material.add", [ _material ]);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("material.import", function (_path = undefined, _index = -1)
    {
        _path ??= StashDialogOpen("Import Material", [ "bmat" ]);
        
        var _paths = is_array(_path) ? _path : [ _path ];
        
        var _i = 0;
        repeat (array_length(_paths))
        {
            if (_paths[_i] != "")
            {
                var _material = AppMaterialLoad(_paths[_i]);
                
                if (_material != undefined)
                {
                    if (_material.name == "")
                    {
                        _material.name = filename_change_ext(filename_name(_paths[_i]), "");
                    }
                    
                    CmdrCommandRun("material.add", [ _material, _index ]);
                    
                    if (_index >= 0)
                    {
                        _index++;
                    }
                }
            }
            
            _i++;
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("material.duplicate", function (_index)
    {
        var _material = BactaModelGet().GetMaterial(_index);
        
        if (_material != undefined)
        {
            var _copy = _material.Clone();
            _copy.name += " Copy";
            
            CmdrCommandRun("material.add", [ _copy ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("material.export", function (_index)
    {
        var _material = BactaModelGet().GetMaterial(_index);
        
        if (_material == undefined)
        {
            return undefined;
        }
        
        var _path = StashDialogSave("Export Material", [ "bmat" ], $"material{_index}.bmat");
        
        if (_path != "")
        {
            _material.Save(_path);
            _material.path = _path;
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("material.export.all", function (_indices = undefined)
    {
        var _model = BactaModelGet();
        
        _indices ??= AppIndexRange(_model.GetMaterialCount());
        
        if (array_length(_indices) == 0)
        {
            return undefined;
        }
        
        var _path = StashDialogSave("Export Materials", [ "bmat" ], $"material{_indices[0]}.bmat");
        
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
            var _material = _model.GetMaterial(_indices[_i]);
            
            if (_material != undefined)
            {
                array_push(_jobs, { material: _material, path: $"{_directory}material{_indices[_i]}{_extension}" });
            }
            
            _i++;
        }
        
        
        AppExportTask("Exporting materials", _jobs, function (_job)
        {
            _job.material.Save(_job.path);
            _job.material.path = _job.path;
        });
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("material.replace.file", function (_index, _path = undefined)
    {
        if (BactaModelGet().GetMaterial(_index) == undefined)
        {
            return undefined;
        }
        
        _path ??= StashDialogOpen("Replace Material", [ "bmat" ]);
        
        if (_path == "")
        {
            return undefined;
        }
        
        var _material = AppMaterialLoad(_path);
        
        if (_material != undefined)
        {
            CmdrCommandRun("material.replace", [ _index, _material ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("material.replace", function (_index, _material)
    {
        var _model = BactaModelGet();
        var _old = _model.GetMaterial(_index);
        
        if (_old == undefined)
        {
            _material.Destroy();
            return undefined;
        }
        
        if (_material.vertexFormat != _old.vertexFormat || _material.vertexAttributes != _old.vertexAttributes)
        {
            __AppTrace($"Material {_index} vertex format is not replaced.");
            _material.vertexFormat = _old.vertexFormat;
            _material.vertexAttributes = _old.vertexAttributes;
        }
        
        _material.name = _old.name;
        
        return AppMementoReplace(method({ model: _model, index: _index }, function (_material)
        {
            return model.ReplaceMaterial(index, _material);
        }), _material, $"model:material:{_index}", function (_material)
        {
            _material.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("material.remove", function (_index)
    {
        var _model = BactaModelGet();
        var _indices = is_array(_index) ? _index : [ _index ];
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            if (_model.GetMaterial(_indices[_i]) == undefined)
            {
                return undefined;
            }
            
            _i++;
        }
        
        return AppMementoListMany(method(_model, _model.RemoveMaterial), method(_model, _model.RestoreMaterial), _indices, "model:material:", AppSelectionNeighbour("material"), function (_material)
        {
            _material.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("material.move", function (_from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetMaterial(_from) == undefined || _model.GetMaterial(_to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method({ model: _model }, function (_from, _to)
        {
            model.MoveMaterial(_from, _to);
        }), _from, _to, "model:material:");
    }, _options);
    
    CmdrCommandAdd("material.set", function (_index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _material = _model.GetMaterial(_index);
        
        if (_material == undefined)
        {
            return undefined;
        }
        
        return AppMementoSet(_material, method({ model: _model, index: _index }, function (_values)
        {
            return model.SetMaterialValues(index, _values);
        }), _values, _old, $"model:material:{_index}");
    }, _options);
}