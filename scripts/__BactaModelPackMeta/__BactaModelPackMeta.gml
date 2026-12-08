// Feather disable all

function __BactaModelPackMeta(_model, _data)
{
    static _system = __BactaSystem();
    
    // Textures
    var _textures = [  ];
    
    var _i = 0;
    repeat (array_length(_model.__textures))
    {
        var _texture = _model.__textures[_i];
        var _index = -1;
        
        if (_texture.data != undefined && buffer_exists(_texture.data))
        {
            _index = array_length(_data);
            array_push(_data, { usage: BACTA_MODEL_DATA_TEXTURE, buffer: _texture.data });
        }
        
        array_push(_textures, {
            name: _texture.name,
            width: _texture.width,
            height: _texture.height,
            mipCount: _texture.mipCount,
            cubemap: _texture.cubemap,
            checksum: variable_clone(_texture.checksum),
            flags: _texture.flags,
            unknown: variable_clone(_texture.unknown),
            data: _index,
        });
        
        _i++;
    }
    
    // Materials
    var _materials = [  ];
    
    _i = 0;
    repeat (array_length(_model.__materials))
    {
        array_push(_materials, _model.__materials[_i].Serialize());
        _i++;
    }
    
    // Meshes
    var _meshes = [  ];
    
    _i = 0;
    repeat (array_length(_model.__meshes))
    {
        var _mesh = _model.__meshes[_i];
        var _entry = BactaMeshSerialize(_mesh);
        
        _entry.geometry = __BactaFieldsSerialize(_mesh, _system.__nu20GeometryFields);
        array_push(_meshes, _entry);
        
        _i++;
    }
    
    // Locators
    var _locators = [  ];
    
    _i = 0;
    repeat (array_length(_model.__locators))
    {
        var _locator = _model.__locators[_i];
        
        array_push(_locators, {
            name: _locator.name,
            fields: __BactaFieldsSerialize(_locator, _system.__nu20LocatorFields),
        });
        
        _i++;
    }
    
    // Game models
    var _gameModels = [  ];
    
    _i = 0;
    repeat (array_length(_model.__gameModels))
    {
        var _gameModel = _model.__gameModels[_i];
        var _entries = [  ];
        
        var _e = 0;
        repeat (array_length(_gameModel.entries))
        {
            array_push(_entries, [ _gameModel.entries[_e].mesh, _gameModel.entries[_e].material ]);
            _e++;
        }
        
        array_push(_gameModels, { name: _gameModel.name, entries: _entries });
        _i++;
    }
    
    // Layers
    var _layers = [  ];
    
    _i = 0;
    repeat (array_length(_model.__layers))
    {
        var _layer = _model.__layers[_i];
        var _placements = [  ];
        
        var _p = 0;
        repeat (array_length(_layer.placements))
        {
            var _placement = _layer.placements[_p];
            
            array_push(_placements, {
                model: _placement.model,
                skinned: _placement.skinned,
                bone: _placement.bone,
                flags: _placement.flags,
            });
            
            _p++;
        }
        
        array_push(_layers, {
            name: _layer.name,
            prefixed: _layer.prefixed,
            named: _layer.named,
            placements: _placements,
        });
        
        _i++;
    }
    
    // Shadow groups
    var _shadowGroups = [  ];
    
    _i = 0;
    repeat (array_length(_model.__shadowGroups))
    {
        var _group = _model.__shadowGroups[_i];
        
        array_push(_shadowGroups, {
            fields: __BactaFieldsSerialize(_group, _system.__nu20ShadowGroupFields),
            ellipses: variable_clone(_group.ellipses),
            cylinders: variable_clone(_group.cylinders),
        });
        
        _i++;
    }
    
    return {
        type: _model.__type,
        version: _model.__version,
        bounds: variable_clone(_model.__bounds),
        nu20: variable_clone(_model.__nu20),
        textures: _textures,
        materials: _materials,
        meshes: _meshes,
        armature: BactaArmatureSerialize(_model),
        locators: _locators,
        gameModels: _gameModels,
        layers: _layers,
        shadowGroups: _shadowGroups,
    };
}