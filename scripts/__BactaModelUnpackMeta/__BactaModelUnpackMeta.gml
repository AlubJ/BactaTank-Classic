// Feather disable all

function __BactaModelUnpackMeta(_meta, _data)
{
    static _system = __BactaSystem();
    
    if (!is_struct(_meta))
    {
        __BactaFail("Metadata is damaged.");
    }
    
    var _model = new BactaModel();
    
    var _type = _meta[$ "type"];
    var _version = _meta[$ "version"];
    
    if (!is_numeric(_type) || !is_numeric(_version))
    {
        __BactaFail("Model type or version is missing.");
    }
    
    _model.__type = _type;
    _model.__version = _version;
    
    if (is_struct(_meta[$ "bounds"]))
    {
        _model.__bounds = _meta.bounds;
    }
    
    if (is_struct(_meta[$ "nu20"]))
    {
        var _names = struct_get_names(_meta.nu20);
        
        var _n = 0;
        repeat (array_length(_names))
        {
            if (is_ptr(_meta.nu20[$ _names[_n]]))
            {
                _meta.nu20[$ _names[_n]] = undefined;
            }
            
            _n++;
        }
        
        _model.__nu20 = _meta.nu20;
    }
    
    // Textures
    var _textures = _meta[$ "textures"] ?? [  ];
    
    var _i = 0;
    repeat (array_length(_textures))
    {
        var _entry = _textures[_i];
        var _texture = new BactaTexture();
        
        _texture.name = _entry[$ "name"] ?? "";
        _texture.width = _entry[$ "width"] ?? 0;
        _texture.height = _entry[$ "height"] ?? 0;
        _texture.mipCount = _entry[$ "mipCount"] ?? 0;
        _texture.cubemap = bool(_entry[$ "cubemap"] ?? false);
        _texture.checksum = __BactaReadValues(_entry[$ "checksum"] ?? array_create(16, 0), 16, $"Texture {_i} checksum");
        _texture.flags = _entry[$ "flags"] ?? 0;
        _texture.unknown = is_struct(_entry[$ "unknown"]) ? _entry.unknown : {  };
        
        var _index = _entry[$ "data"] ?? -1;
        
        if (_index >= 0)
        {
            if (_index >= array_length(_data) || _data[_index].usage != BACTA_MODEL_DATA_TEXTURE || _data[_index].used)
            {
                __BactaFail($"Texture {_i} data is missing.");
            }
            
            _texture.data = _data[_index].buffer;
            _data[_index].used = true;
        }
        
        array_push(_model.__textures, _texture);
        _i++;
    }
    
    // Materials
    var _materials = _meta[$ "materials"] ?? [  ];
    
    _i = 0;
    repeat (array_length(_materials))
    {
        array_push(_model.__materials, BactaMaterialDeserialize(_materials[_i]));
        _i++;
    }
    
    // Meshes
    var _meshes = _meta[$ "meshes"] ?? [  ];
    
    _i = 0;
    repeat (array_length(_meshes))
    {
        var _mesh = BactaMeshDeserialize(_meshes[_i]);
        __BactaFieldsDeserialize(_mesh, _meshes[_i][$ "geometry"] ?? {  }, _system.__nu20GeometryFields, $"Mesh {_i}");
        
        array_push(_model.__meshes, _mesh);
        _i++;
    }
    
    // Armature
    var _armature = _meta[$ "armature"];
    
    if (is_struct(_armature) && array_length(_armature[$ "bones"] ?? [  ]) > 0)
    {
        var _skeleton = BactaArmatureDeserialize(_armature);
        _model.__bones = _skeleton.bones;
        _model.__overrideBones = _skeleton.overrideBones;
    }
    
    // Locators
    var _locators = _meta[$ "locators"] ?? [  ];
    
    _i = 0;
    repeat (array_length(_locators))
    {
        var _locator = new BactaLocator();
        __BactaFieldsDeserialize(_locator, _locators[_i][$ "fields"], _system.__nu20LocatorFields, $"Locator {_i}");
        _locator.name = _locators[_i][$ "name"] ?? "";
        
        array_push(_model.__locators, _locator);
        _i++;
    }
    
    // Game models
    var _gameModels = _meta[$ "gameModels"] ?? [  ];
    
    _i = 0;
    repeat (array_length(_gameModels))
    {
        var _source = _gameModels[_i];
        var _gameModel = new BactaGameModel(_source[$ "name"] ?? "");
        var _entries = _source[$ "entries"] ?? [  ];
        
        var _e = 0;
        repeat (array_length(_entries))
        {
            var _pair = __BactaReadValues(_entries[_e], 2, $"Game model {_i} entry {_e}");
            array_push(_gameModel.entries, new BactaGameModelEntry(_pair[0], _pair[1]));
            _e++;
        }
        
        array_push(_model.__gameModels, _gameModel);
        _i++;
    }
    
    // Layers
    var _layers = _meta[$ "layers"] ?? [  ];
    
    _i = 0;
    repeat (array_length(_layers))
    {
        var _source = _layers[_i];
        var _layer = new BactaLayer();
        
        _layer.name = _source[$ "name"] ?? "";
        _layer.prefixed = bool(_source[$ "prefixed"] ?? true);
        _layer.named = bool(_source[$ "named"] ?? true);
        
        var _placements = _source[$ "placements"] ?? [  ];
        
        var _p = 0;
        repeat (array_length(_placements))
        {
            var _placement = _placements[_p];
            array_push(_layer.placements, new BactaLayerPlacement(_placement[$ "model"] ?? -1, bool(_placement[$ "skinned"] ?? true), _placement[$ "bone"] ?? -1, _placement[$ "flags"] ?? 4));
            _p++;
        }
        
        array_push(_model.__layers, _layer);
        _i++;
    }
    
    // Shadow groups
    var _shadowGroups = _meta[$ "shadowGroups"] ?? [  ];
    
    _i = 0;
    repeat (array_length(_shadowGroups))
    {
        var _source = _shadowGroups[_i];
        var _group = new BactaShadowGroup();
        
        __BactaFieldsDeserialize(_group, _source[$ "fields"], _system.__nu20ShadowGroupFields, $"Shadow group {_i}");
        _group.ellipses = __BactaReadValues(_source[$ "ellipses"] ?? [  ], -1, $"Shadow group {_i} ellipses");
        _group.cylinders = __BactaReadValues(_source[$ "cylinders"] ?? [  ], -1, $"Shadow group {_i} cylinders");
        
        array_push(_model.__shadowGroups, _group);
        _i++;
    }
    
    return _model;
}