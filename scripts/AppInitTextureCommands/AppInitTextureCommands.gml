///
/// Initialise all texture commands
///
function AppInitTextureCommands()
{
    static _options = { enabled: function () { return AppModelIsEditable(); }, allowDuringTask: false };
    
    CmdrCommandAdd("texture.set", function (_index, _values, _old = undefined)
    {
        var _model = BactaModelGet();
        var _texture = _model.GetTexture(_index);
        
        if (_texture == undefined)
        {
            return undefined;
        }
        
        return AppMementoSet(_texture, method({ model: _model, index: _index }, function (_values)
        {
            return model.SetTextureValues(index, _values);
        }), _values, _old, $"model:texture:{_index}");
    }, _options);
    
    CmdrCommandAdd("texture.add", function (_texture, _index = -1)
    {
        var _model = BactaModelGet();
        
        if (_model.GetTextureCount() >= BACTA_MODEL_TEXTURE_LIMIT)
        {
            UIMessage("Couldn't add texture", $"A model can't have more than {BACTA_MODEL_TEXTURE_LIMIT} textures.");
            _texture.Destroy();
            return undefined;
        }
        
        var _at = (_index < 0) ? _model.GetTextureCount() : _index;
        
        return AppMementoList(method(_model, _model.RemoveTexture), method(_model, _model.RestoreTexture), _at, _texture, "model:texture:", "", function (_texture)
        {
            _texture.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("texture.new", function ()
    {
        var _texture = BactaTextureCreatePlaceholder();
        _texture.name = "New Texture";
        
        CmdrCommandRun("texture.add", [ _texture ]);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("texture.import", function (_path = undefined, _index = -1)
    {
        _path ??= StashDialogOpen("Import Texture", [ "dds", "png" ]);
        
        var _paths = is_array(_path) ? _path : [ _path ];
        
        if (array_length(_paths) == 0 || _paths[0] == "")
        {
            return undefined;
        }
        
        AppTextureLoad(_paths[0], method({ paths: _paths, index: _index }, function (_texture)
        {
            _texture.name = filename_change_ext(filename_name(paths[0]), "");
            CmdrCommandRun("texture.add", [ _texture, index ]);
            
            var _count = array_length(paths) - 1;
            
            if (_count > 0)
            {
                var _rest = array_create(_count);
                array_copy(_rest, 0, paths, 1, _count);
                
                CmdrCommandRun("texture.import", [ _rest, (index < 0) ? -1 : index + 1 ]);
            }
        }));
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("texture.duplicate", function (_index)
    {
        var _texture = BactaModelGet().GetTexture(_index);
        
        if (_texture != undefined)
        {
            var _copy = _texture.Clone();
            _copy.name += " Copy";
            
            CmdrCommandRun("texture.add", [ _copy ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("texture.remove", function (_index)
    {
        var _model = BactaModelGet();
        var _indices = is_array(_index) ? _index : [ _index ];
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            if (_model.GetTexture(_indices[_i]) == undefined)
            {
                return undefined;
            }
            
            _i++;
        }
        
        return AppMementoListMany(method(_model, _model.RemoveTexture), method(_model, _model.RestoreTexture), _indices, "model:texture:", AppSelectionNeighbour("texture"), function (_texture)
        {
            _texture.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("texture.export", function (_index)
    {
        var _texture = BactaModelGet().GetTexture(_index);
        
        if (_texture == undefined || _texture.data == undefined)
        {
            return undefined;
        }
        
        var _path = StashDialogSave("Export Texture", [ "dds", "png" ], $"texture{_index}.dds");
    
        if (_path != "")
        {
            AppTextureExport([ { texture: _texture, path: _path } ]);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("texture.export.all", function (_indices = undefined)
    {
        var _model = BactaModelGet();
        
        _indices ??= AppIndexRange(_model.GetTextureCount());
        
        if (array_length(_indices) == 0)
        {
            return undefined;
        }
        
        var _path = StashDialogSave("Export Textures", [ "dds", "png" ], $"texture{_indices[0]}.dds");
        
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
            var _texture = _model.GetTexture(_indices[_i]);
            
            if (_texture.data != undefined)
            {
                array_push(_jobs, { texture: _texture, path: $"{_directory}texture{_indices[_i]}{_extension}" });
            }
            
            _i++;
        }
        
        AppTextureExport(_jobs);
        return undefined;
    }, _options);
    
    CmdrCommandAdd("texture.replace.file", function (_index, _path = undefined, _reload = false)
    {
        _path ??= StashDialogOpen("Replace Texture", [ "dds", "png" ]);
        
        if (_path != "")
        {
            var _old = BactaModelGet().GetTexture(_index);
            var _options = (_reload && _old != undefined) ? _old.importOptions : undefined;
            
            AppTextureLoad(_path, method({ index: _index }, function (_texture)
            {
                CmdrCommandRun("texture.replace", [ index, _texture ]);
            }), _options);
        }
        
        return undefined;
    }, _options);
    
    CmdrCommandAdd("texture.replace", function (_index, _texture)
    {
        var _model = BactaModelGet();
        var _old = _model.GetTexture(_index);
        
        if (_old == undefined)
        {
            _texture.Destroy();
            return undefined;
        }
        
        _texture.name = _old.name;
        _texture.flags = _old.flags;
        _texture.unknown = variable_clone(_old.unknown);
        
        return AppMementoReplace(method({ model: _model, index: _index }, function (_texture)
        {
            return model.ReplaceTexture(index, _texture);
        }), _texture, $"model:texture:{_index}", function (_texture)
        {
            _texture.Destroy();
        });
    }, _options);
    
    CmdrCommandAdd("texture.move", function (_from, _to)
    {
        var _model = BactaModelGet();
        
        if (_from == _to || _model.GetTexture(_from) == undefined || _model.GetTexture(_to) == undefined)
        {
            return undefined;
        }
        
        return AppMementoMove(method({ model: _model }, function (_from, _to)
        {
            model.MoveTexture(_from, _to);
        }), _from, _to, "model:texture:");
    }, _options);
}