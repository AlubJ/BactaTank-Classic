function AppInitMeshCommands()
{
    static _options = { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false };
    
    CmdrCommandAdd("mesh.set", function (_index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _mesh = _model.GetMesh(_index);
        
        if (_mesh == undefined)
        {
            return undefined;
        }
        
        return AppMementoSet(_mesh, method({ model: _model, index: _index }, function (_values)
        {
            return model.SetMeshValues(index, _values);
        }), _values, _old, $"model:mesh:{_index}");
    }, _options);
    
    CmdrCommandAdd("mesh.add", function (_mesh, _index = -1)
    {
        var _model = BactaModelGet();
        var _at = (_index < 0) ? _model.GetMeshCount() : _index;
        
        return AppMementoList(method(_model, _model.RemoveMesh), method(_model, _model.RestoreMesh), _at, _mesh, "model:mesh:", "", function (_mesh)
        {
            _mesh.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("mesh.import", function (_path = undefined, _index = -1)
    {
        _path ??= StashDialogOpen("Import Mesh", [ "bmesh" ]);
        
        var _paths = is_array(_path) ? _path : [ _path ];
        
        var _i = 0;
        repeat (array_length(_paths))
        {
            if (_paths[_i] != "")
            {
                var _mesh = AppMeshLoad(_paths[_i]);
                
                if (_mesh != undefined)
                {
                    CmdrCommandRun("mesh.add", [ _mesh, _index ]);
                    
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
    
    CmdrCommandAdd("mesh.duplicate", function (_index)
    {
        var _mesh = BactaModelGet().GetMesh(_index);
        
        if (_mesh != undefined)
        {
            var _copy = _mesh.Clone();
            _copy.name += " Copy";
            
            CmdrCommandRun("mesh.add", [ _copy, _index + 1 ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("mesh.remove", function (_index)
    {
        var _model = BactaModelGet();
        var _indices = is_array(_index) ? _index : [ _index ];
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            if (_model.GetMesh(_indices[_i]) == undefined)
            {
                return undefined;
            }
            
            _i++;
        }
        
        return AppMementoListMany(method(_model, _model.RemoveMesh), method(_model, _model.RestoreMesh), _indices, "model:mesh:", AppSelectionNeighbour("mesh"), function (_mesh)
        {
            _mesh.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("mesh.move", function (_from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetMesh(_from) == undefined || _model.GetMesh(_to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method(_model, _model.MoveMesh), _from, _to, "model:mesh:");
    }, _options);
    
    CmdrCommandAdd("mesh.replace", function (_index, _mesh)
    {
        var _model = BactaModelGet();
        var _old = _model.GetMesh(_index);
        
        if (_old == undefined)
        {
            _mesh.Destroy();
            return undefined;
        }
        
        _mesh.name = _old.name;
        
        return AppMementoReplace(method({ model: _model, index: _index }, function (_mesh)
        {
            return model.ReplaceMesh(index, _mesh);
        }), _mesh, $"model:mesh:{_index}", function (_mesh)
        {
            _mesh.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("mesh.replace.file", function (_index, _path = undefined)
    {
        if (BactaModelGet().GetMesh(_index) == undefined)
        {
            return undefined;
        }
        
        _path ??= StashDialogOpen("Replace Mesh", [ "bmesh" ]);
        
        if (_path == "")
        {
            return undefined;
        }
        
        var _mesh = AppMeshLoad(_path);
        
        if (_mesh != undefined)
        {
            CmdrCommandRun("mesh.replace", [ _index, _mesh ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("mesh.export", function (_index = AppSelectionGetIndex(), _path = undefined)
    {
        var _mesh = BactaModelGet().GetMesh(_index);
        
        if (_mesh == undefined)
        {
            return undefined;
        }
        
        _path ??= StashDialogSave("Export Mesh", [ "bmesh" ], $"mesh{_index}.bmesh");
        
        if (_path == "")
        {
            return undefined;
        }
        
        BactaMeshSave(_mesh, _path);
        
        _mesh.path = _path;
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("mesh.export.all", function (_indices = undefined)
    {
        var _model = BactaModelGet();
        
        _indices ??= AppIndexRange(_model.GetMeshCount());
        
        if (array_length(_indices) == 0)
        {
            return undefined;
        }
        
        var _path = StashDialogSave("Export Meshes", [ "bmesh" ], $"mesh{_indices[0]}.bmesh");
        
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
            var _mesh = _model.GetMesh(_indices[_i]);
            
            if (_mesh != undefined)
            {
                array_push(_jobs, { mesh: _mesh, path: $"{_directory}mesh{_indices[_i]}{_extension}" });
            }
            
            _i++;
        }
        
        AppExportTask("Exporting meshes", _jobs, function (_job)
        {
            BactaMeshSave(_job.mesh, _job.path);
            _job.mesh.path = _job.path;
        });
        
        return undefined;
    }, _options);
}