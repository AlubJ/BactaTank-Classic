// Feather disable all

function BactaModel() constructor
{
    __type = BACTA_NU20_TYPE_GHG;
    __version = BACTA_NU20_FORMAT_2;
    
    __textures = [  ];
    __materials = [  ];
    __meshes = [  ];
    __bones = [  ];
    __locators = [  ];
    __gameModels = [  ];
    __layers = [  ];
    __shadowGroups = [  ];
    __instances = [  ];
    __instanceBounds = undefined;
    
    __overrideBones = [  ];
    __bounds = {
        unknown1A0: 0,
        sphereRadius: 0,
        sphereYOffset: 0,
        boundsMin: [0, 0, 0],
        boundsMax: [0, 0, 0],
        cylinderYOffset: 0,
        cylinderHeight: 0,
        cylinderRadius: 0
    };
    
    __nu20 = {  };
    
    #region General
    
    static GetType = function()
    {
        return __type;
    }
    
    static GetVersion = function()
    {
        return __version;
    }
    
    static GetBounds = function()
    {
        if (array_length(__instances) > 0)
        {
            __instanceBounds ??= GetInstancesBounds();
            return __instanceBounds;
        }
        
        return __bounds;
    }
    
    static GetInstancesBounds = function()
    {
        var _min = [ infinity, infinity, infinity ];
        var _max = [ -infinity, -infinity, -infinity ];
        var _found = false;
        
        var _i = 0;
        repeat (array_length(__instances))
        {
            var _instance = __instances[_i];
            var _bounds = GetGameModelBounds(_instance.gameModel);
            var _matrix = _instance.matrix;
            
            var _c = 0;
            repeat (8)
            {
                var _x = (_c & 1) ? _bounds.boundsMax[0] : _bounds.boundsMin[0];
                var _y = (_c & 2) ? _bounds.boundsMax[1] : _bounds.boundsMin[1];
                var _z = (_c & 4) ? _bounds.boundsMax[2] : _bounds.boundsMin[2];
                
                var _tx = _x * _matrix[0] + _y * _matrix[4] + _z * _matrix[8] + _matrix[12];
                var _ty = _x * _matrix[1] + _y * _matrix[5] + _z * _matrix[9] + _matrix[13];
                var _tz = _x * _matrix[2] + _y * _matrix[6] + _z * _matrix[10] + _matrix[14];
                
                _min[0] = min(_min[0], _tx);
                _min[1] = min(_min[1], _ty);
                _min[2] = min(_min[2], _tz);
                _max[0] = max(_max[0], _tx);
                _max[1] = max(_max[1], _ty);
                _max[2] = max(_max[2], _tz);
                
                _c++;
            }
            
            _found = true;
            _i++;
        }
        
        if (!_found)
        {
            return { boundsMin: [ 0, 0, 0 ], boundsMax: [ 0, 0, 0 ] };
        }
        
        return { boundsMin: _min, boundsMax: _max };
    }
    
    static Destroy = function()
    {
        var _i = 0;
        repeat (array_length(__textures))
        {
            __textures[_i].Destroy();
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__materials))
        {
            __materials[_i].Destroy();
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__meshes))
        {
            __meshes[_i].Destroy();
            _i++;
        }
        
        __textures = [  ];
        __materials = [  ];
        __meshes = [  ];
        __gameModels = [  ];
    }
    
    #endregion
    
    #region Textures
    
    static GetTextureCount = function()
    {
        return array_length(__textures);
    }
    
    static GetTexture = function(_index)
    {
        return __ListGet(__textures, _index);
    }
    
    static GetTextureUsers = function(_index)
    {
        var _fields = BactaMaterialGetTextureFields();
        var _users = [  ];
        
        var _m = 0;
        repeat (array_length(__materials))
        {
            var _f = 0;
            repeat (array_length(_fields))
            {
                if (__materials[_m][$ _fields[_f]] == _index)
                {
                    array_push(_users, [ _m, _fields[_f] ]);
                }
                
                _f++;
            }
            
            _m++;
        }
        
        return _users;
    }
    
    static InsertTexture = function(_index, _texture)
    {
        if (array_length(__textures) >= BACTA_MODEL_TEXTURE_LIMIT)
        {
            __BactaTrace($"Cannot add more than {BACTA_MODEL_TEXTURE_LIMIT} textures.");
            return -1;
        }
        
        return __ListInsert(__textures, _index, _texture, __RemapTextureUsers);
    }
    
    static AddTexture = function(_texture)
    {
        return InsertTexture(array_length(__textures), _texture);
    }
    
    static RemoveTexture = function(_index)
    {
        return __ListRemove(__textures, _index, GetTextureUsers, __RemapTextureUsers);
    }
    
    static RestoreTexture = function(_record)
    {
        return __ListRestore(__textures, _record, __RemapTextureUsers, __RelinkTextureUsers);
    }
    
    static MoveTexture = function(_fromIndex, _toIndex)
    {
        return __ListMove(__textures, _fromIndex, _toIndex, __RemapTextureUsers);
    }
    
    static ReplaceTexture = function(_index, _texture)
    {
        return __ListReplace(__textures, _index, _texture);
    }
    
    static SetTextureValues = function(_index, _values)
    {
        return __ListSetValues(__textures, _index, _values);
    }
    
    static __RemapTextureUsers = function(_map)
    {
        var _fields = BactaMaterialGetTextureFields();
        
        var _m = 0;
        repeat (array_length(__materials))
        {
            var _material = __materials[_m];
            
            var _f = 0;
            repeat (array_length(_fields))
            {
                var _value = _material[$ _fields[_f]];
                
                if (_value >= 0 && _value < array_length(_map))
                {
                    _material[$ _fields[_f]] = _map[_value];
                }
                
                _f++;
            }
            
            _m++;
        }
    }
    
    static __RelinkTextureUsers = function(_index, _users)
    {
        var _i = 0;
        repeat (array_length(_users))
        {
            var _user = _users[_i];
            __materials[_user[0]][$ _user[1]] = _index;
            _i++;
        }
    }
    
    #endregion
    
    #region Materials
    
    static GetMaterialCount = function()
    {
        return array_length(__materials);
    }
    
    static GetMaterial = function(_index)
    {
        return __ListGet(__materials, _index);
    }
    
    static GetMaterialUsers = function(_index)
    {
        var _users = [  ];
        
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _entries = __gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_entries))
            {
                if (_entries[_e].material == _index)
                {
                    array_push(_users, _entries[_e]);
                }
                
                _e++;
            }
            
            _g++;
        }
        
        return _users;
    }
    
    static InsertMaterial = function(_index, _material)
    {
        return __ListInsert(__materials, _index, _material, __RemapMaterialUsers);
    }
    
    static AddMaterial = function(_material)
    {
        return InsertMaterial(array_length(__materials), _material);
    }
    
    static RemoveMaterial = function(_index)
    {
        return __ListRemove(__materials, _index, __FindMaterialEntries, __RemapMaterialUsers);
    }
    
    static RestoreMaterial = function(_record)
    {
        return __ListRestore(__materials, _record, __RemapMaterialUsers, __RelinkMaterialUsers);
    }
    
    static MoveMaterial = function(_fromIndex, _toIndex)
    {
        return __ListMove(__materials, _fromIndex, _toIndex, __RemapMaterialUsers);
    }
    
    static ReplaceMaterial = function(_index, _material)
    {
        return __ListReplace(__materials, _index, _material);
    }
    
    static SetMaterialValues = function(_index, _values)
    {
        if (!__IsIndex(__materials, _index))
        {
            return undefined;
        }
        
        var _material = __materials[_index];
        var _old = __SetValues(_material, _values);
        
        if (struct_exists(_values, "shaderFlags") && !struct_exists(_values, "textureFlags"))
        {
            var _changed = _old.shaderFlags ^ _material.shaderFlags;
            
            _old.textureFlags = _material.textureFlags;
            _material.textureFlags = (_material.textureFlags & ~_changed) | (_material.shaderFlags & _changed);
        }
        
        if (struct_exists(_values, "texture") && !struct_exists(_values, "textureIndex"))
        {
            _old.textureIndex = _material.textureIndex;
            _material.textureIndex = _material.texture;
        }
        
        if (struct_names_count(_values) > (struct_exists(_values, "name") ? 1 : 0))
        {
            _material.__gpuDirty = true;
        }
        
        return _old;
    }
    
    static __RemapMaterialUsers = function(_map)
    {
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _entries = __gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_entries))
            {
                var _entry = _entries[_e];
                
                if (_entry.material >= 0 && _entry.material < array_length(_map))
                {
                    _entry.material = _map[_entry.material];
                }
                
                _e++;
            }
            
            _g++;
        }
    }
    
    static __RelinkMaterialUsers = function(_index, _users)
    {
        var _i = 0;
        repeat (array_length(_users))
        {
            _users[_i].material = _index;
            _i++;
        }
    }
    
    static GetMaterialUsers = function(_index)
    {
        var _users = [  ];
        
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _entries = __gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_entries))
            {
                if (_entries[_e].material == _index)
                {
                    array_push(_users, { gameModel: _g, entry: _e });
                }
                
                _e++;
            }
            
            _g++;
        }
        
        return _users;
    }
    
    static __FindMaterialEntries = function(_index)
    {
        var _entries = [  ];
        
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _source = __gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_source))
            {
                if (_source[_e].material == _index)
                {
                    array_push(_entries, _source[_e]);
                }
                
                _e++;
            }
            
            _g++;
        }
        
        return _entries;
    }
    
    #endregion
    
    #region Meshes
    
    static GetMeshCount = function()
    {
        return array_length(__meshes);
    }
    
    static GetMesh = function(_index)
    {
        return __ListGet(__meshes, _index);
    }
    
    static GetMeshesBounds = function(_indices)
    {
        var _min = [ infinity, infinity, infinity ];
        var _max = [ -infinity, -infinity, -infinity ];
        var _found = false;
        
        var _i = 0;
        repeat (array_length(_indices))
        {
            var _mesh = GetMesh(_indices[_i]);
            
            if (_mesh != undefined)
            {
                var _positions = _mesh.vertices[$ "position"] ?? [  ];
                
                var _v = 0;
                repeat (array_length(_positions) div 3)
                {
                    var _c = 0;
                    repeat (3)
                    {
                        var _value = _positions[_v * 3 + _c];
                        _min[_c] = min(_min[_c], _value);
                        _max[_c] = max(_max[_c], _value);
                        _c++;
                    }
                    
                    _found = true;
                    _v++;
                }
            }
            
            _i++;
        }
        
        if (!_found)
        {
            return { boundsMin: [ 0, 0, 0 ], boundsMax: [ 0, 0, 0 ] };
        }
        
        return { boundsMin: _min, boundsMax: _max };
    }
    
    static GetMeshUsers = function(_index)
    {
        var _users = [  ];
        
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _entries = __gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_entries))
            {
                if (_entries[_e].mesh == _index)
                {
                    array_push(_users, { gameModel: _g, entry: _e, material: _entries[_e].material });
                }
                
                _e++;
            }
            
            _g++;
        }
        
        return _users;
    }
    
    static GetShapeChannelCount = function()
    {
        var _count = 0;
        
        var _i = 0;
        repeat (array_length(__meshes))
        {
            _count = max(_count, array_length(__meshes[_i].dynamicBuffers));
            _i++;
        }
        
        return _count;
    }
    
    static SetMeshValues = function(_index, _values)
    {
        return __ListSetValues(__meshes, _index, _values);
    }
    
    static InsertMesh = function(_index, _mesh)
    {
        return __ListInsert(__meshes, _index, _mesh, __RemapMeshUsers);
    }
    
    static AddMesh = function(_mesh)
    {
        return InsertMesh(array_length(__meshes), _mesh);
    }
    
    static RemoveMesh = function(_index)
    {
        return __ListRemove(__meshes, _index, __UnlinkMeshUsers, __RemapMeshUsers);
    }
    
    static RestoreMesh = function(_record)
    {
        return __ListRestore(__meshes, _record, __RemapMeshUsers, __RelinkMeshUsers);
    }
    
    static MoveMesh = function(_fromIndex, _toIndex)
    {
        return __ListMove(__meshes, _fromIndex, _toIndex, __RemapMeshUsers);
    }
    
    static ReplaceMesh = function(_index, _mesh)
    {
        return __ListReplace(__meshes, _index, _mesh);
    }
    
    static __FindMeshEntries = function(_index)
    {
        var _entries = [  ];
        
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _source = __gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_source))
            {
                if (_source[_e].mesh == _index)
                {
                    array_push(_entries, _source[_e]);
                }
                
                _e++;
            }
            
            _g++;
        }
        
        return _entries;
    }
    
    static __RemapMeshUsers = function(_map)
    {
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _entries = __gameModels[_g].entries;
            
            var _e = 0;
            repeat (array_length(_entries))
            {
                var _entry = _entries[_e];
                
                if (_entry.mesh >= 0 && _entry.mesh < array_length(_map))
                {
                    _entry.mesh = _map[_entry.mesh];
                }
                
                _e++;
            }
            
            _g++;
        }
    }
    
    static __RelinkMeshUsers = function(_index, _users)
    {
        var _i = array_length(_users) - 1;
        repeat (array_length(_users))
        {
            var _user = _users[_i];
            
            _user.entry.mesh = _index;
            array_insert(__gameModels[_user.gameModel].entries, _user.index, _user.entry);
            
            _i--;
        }
    }
    
    static __UnlinkMeshUsers = function(_index)
    {
        var _users = [  ];
        
        var _g = 0;
        repeat (array_length(__gameModels))
        {
            var _entries = __gameModels[_g].entries;
            
            var _e = array_length(_entries) - 1;
            repeat (array_length(_entries))
            {
                if (_entries[_e].mesh == _index)
                {
                    array_push(_users, { gameModel: _g, index: _e, entry: _entries[_e] });
                    array_delete(_entries, _e, 1);
                }
                
                _e--;
            }
            
            _g++;
        }
        
        return _users;
    }
    
    #endregion
    
    #region Armature
    
    static GetBoneCount = function()
    {
        return array_length(__bones);
    }
    
    static GetBone = function(_index)
    {
        return __ListGet(__bones, _index);
    }
    
    static SetBoneValues = function(_index, _values)
    {
        return __ListSetValues(__bones, _index, _values);
    }
    
    static GetBoneWorldMatrices = function()
    {
        var _count = array_length(__bones);
        var _worlds = array_create(_count, undefined);
        
        var _i = 0;
        repeat (_count)
        {
            var _bone = __bones[_i];
            var _parent = _bone.parent;
            
            if (_parent >= 0 && _parent < _i)
            {
                _worlds[_i] = matrix_multiply(_bone.bindMatrix, _worlds[_parent]);
            }
            else
            {
                _worlds[_i] = _bone.bindMatrix;
            }
            
            _i++;
        }
        
        return _worlds;
    }
    
    static GetBoneRefCount = function()
    {
        var _count = 0;
        
        var _l = 0;
        repeat (array_length(__layers))
        {
            var _placements = __layers[_l].placements;
            
            var _p = 0;
            repeat (array_length(_placements))
            {
                _count = max(_count, _placements[_p].GetAttachBone() + 1);
                _p++;
            }
            
            _l++;
        }
        
        var _i = 0;
        repeat (array_length(__locators))
        {
            _count = max(_count, __locators[_i].bone + 1);
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__shadowGroups))
        {
            _count = max(_count, __shadowGroups[_i].bone + 1);
            _i++;
        }
        
        return _count;
    }
    
    static GetArmature = function()
    {
        return { bones: __bones, overrideBones: __overrideBones };
    }
    
    static SetArmature = function(_armature)
    {
        var _old = GetArmature();
        
        __bones = _armature.bones;
        __overrideBones = _armature.overrideBones;
        __BactaModelChanged();
        
        return _old;
    }
    
    #endregion
    
    #region Locators
    
    static GetLocatorCount = function()
    {
        return array_length(__locators);
    }
    
    static GetLocator = function(_index)
    {
        return __ListGet(__locators, _index);
    }
    
    static InsertLocator = function(_index, _locator)
    {
        return __ListInsert(__locators, _index, _locator);
    }
    
    static AddLocator = function(_locator)
    {
        return InsertLocator(array_length(__locators), _locator);
    }
    
    static RemoveLocator = function(_index)
    {
        return __ListRemove(__locators, _index);
    }
    
    static RestoreLocator = function(_record)
    {
        return __ListRestore(__locators, _record);
    }
    
    static MoveLocator = function(_fromIndex, _toIndex)
    {
        return __ListMove(__locators, _fromIndex, _toIndex);
    }
    
    static ReplaceLocator = function(_index, _locator)
    {
        return __ListReplace(__locators, _index, _locator);
    }
    
    static SetLocatorValues = function(_index, _values)
    {
        return __ListSetValues(__locators, _index, _values);
    }
    
    #endregion
    
    #region Game Models
    
    static GetGameModelCount = function()
    {
        return array_length(__gameModels);
    }
    
    static GetGameModel = function(_index)
    {
        return __ListGet(__gameModels, _index);
    }
    
    static GetGameModelUsers = function(_index)
    {
        var _users = [  ];
        
        var _l = 0;
        repeat (array_length(__layers))
        {
            var _placements = __layers[_l].placements;
            
            var _p = 0;
            repeat (array_length(_placements))
            {
                if (_placements[_p].model == _index)
                {
                    array_push(_users, { layer: _l, index: _p });
                }
                
                _p++;
            }
            
            _l++;
        }
        
        return _users;
    }
    
    static InsertGameModel = function(_index, _gameModel)
    {
        return __ListInsert(__gameModels, _index, _gameModel, __RemapGameModelUsers);
    }
    
    static AddGameModel = function(_gameModel)
    {
        return InsertGameModel(array_length(__gameModels), _gameModel);
    }
    
    static RemoveGameModel = function(_index)
    {
        return __ListRemove(__gameModels, _index, __UnlinkGameModelUsers, __RemapGameModelUsers);
    }
    
    static RestoreGameModel = function(_record)
    {
        return __ListRestore(__gameModels, _record, __RemapGameModelUsers, __RelinkGameModelUsers);
    }
    
    static MoveGameModel = function(_fromIndex, _toIndex)
    {
        return __ListMove(__gameModels, _fromIndex, _toIndex, __RemapGameModelUsers);
    }
    
    static ReplaceGameModel = function(_index, _gameModel)
    {
        return __ListReplace(__gameModels, _index, _gameModel);
    }
    
    static SetGameModelValues = function(_index, _values)
    {
        return __ListSetValues(__gameModels, _index, _values);
    }
    
    static GetGameModelMeshes = function(_index)
    {
        var _gameModel = GetGameModel(_index);
        var _meshes = [  ];
        
        if (_gameModel == undefined)
        {
            return _meshes;
        }
        
        var _e = 0;
        repeat (array_length(_gameModel.entries))
        {
            var _mesh = _gameModel.entries[_e].mesh;
            
            if (__IsIndex(__meshes, _mesh))
            {
                array_push(_meshes, _mesh);
            }
            
            _e++;
        }
        
        return _meshes;
    }
    
    static IsGameModelBlended = function(_index)
    {
        var _meshes = GetGameModelMeshes(_index);
        
        var _i = 0;
        repeat (array_length(_meshes))
        {
            if (array_length(__meshes[_meshes[_i]].dynamicBuffers) > 0)
            {
                return true;
            }
            
            _i++;
        }
        
        return false;
    }
    
    static GetGameModelBounds = function(_index)
    {
        var _meshes = GetGameModelMeshes(_index);
        
        if (array_length(_meshes) == 0)
        {
            return __bounds;
        }
        
        return GetMeshesBounds(_meshes);
    }
    
    static __RemapGameModelUsers = function(_map)
    {
        var _l = 0;
        repeat (array_length(__layers))
        {
            var _placements = __layers[_l].placements;
            
            var _p = 0;
            repeat (array_length(_placements))
            {
                var _placement = _placements[_p];
                
                if (_placement.model >= 0 && _placement.model < array_length(_map))
                {
                    _placement.model = _map[_placement.model];
                }
                
                _p++;
            }
            
            _l++;
        }
    }
    
    static __UnlinkGameModelUsers = function(_index)
    {
        var _users = [  ];
        
        var _l = 0;
        repeat (array_length(__layers))
        {
            var _placements = __layers[_l].placements;
            
            var _p = array_length(_placements) - 1;
            repeat (array_length(_placements))
            {
                if (_placements[_p].model == _index)
                {
                    array_push(_users, { layer: _l, index: _p, placement: _placements[_p] });
                    array_delete(_placements, _p, 1);
                }
                
                _p--;
            }
            
            _l++;
        }
        
        return _users;
    }
    
    static __RelinkGameModelUsers = function(_index, _users)
    {
        // Removed last to first, put back first to last
        var _i = array_length(_users) - 1;
        repeat (array_length(_users))
        {
            var _user = _users[_i];
            
            _user.placement.model = _index;
            array_insert(__layers[_user.layer].placements, _user.index, _user.placement);
            
            _i--;
        }
    }
    
    #endregion
    
    #region Game Model Entries
    
    static GetGameModelEntryCount = function(_index)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? array_length(_gameModel.entries) : 0;
    }
    
    static GetGameModelEntry = function(_index, _entry)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? __ListGet(_gameModel.entries, _entry) : undefined;
    }
    
    static InsertGameModelEntry = function(_index, _entry, _value)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? __ListInsert(_gameModel.entries, _entry, _value) : -1;
    }
    
    static AddGameModelEntry = function(_index, _value)
    {
        return InsertGameModelEntry(_index, GetGameModelEntryCount(_index), _value);
    }
    
    static RemoveGameModelEntry = function(_index, _entry)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? __ListRemove(_gameModel.entries, _entry) : undefined;
    }
    
    static RestoreGameModelEntry = function(_index, _record)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? __ListRestore(_gameModel.entries, _record) : -1;
    }
    
    static MoveGameModelEntry = function(_index, _fromEntry, _toEntry)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? __ListMove(_gameModel.entries, _fromEntry, _toEntry) : false;
    }
    
    static ReplaceGameModelEntry = function(_index, _entry, _value)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? __ListReplace(_gameModel.entries, _entry, _value) : undefined;
    }
    
    static SetGameModelEntryValues = function(_index, _entry, _values)
    {
        var _gameModel = GetGameModel(_index);
        return (_gameModel != undefined) ? __ListSetValues(_gameModel.entries, _entry, _values) : undefined;
    }
    
    #endregion
    
    #region Layers
    
    static GetLayerCount = function()
    {
        return array_length(__layers);
    }
    
    static GetLayer = function(_index)
    {
        return __ListGet(__layers, _index);
    }
    
    static InsertLayer = function(_index, _layer)
    {
        return __ListInsert(__layers, _index, _layer);
    }
    
    static AddLayer = function(_layer)
    {
        return InsertLayer(array_length(__layers), _layer);
    }
    
    static RemoveLayer = function(_index)
    {
        return __ListRemove(__layers, _index);
    }
    
    static RestoreLayer = function(_record)
    {
        return __ListRestore(__layers, _record);
    }
    
    static MoveLayer = function(_fromIndex, _toIndex)
    {
        return __ListMove(__layers, _fromIndex, _toIndex);
    }
    
    static ReplaceLayer = function(_index, _layer)
    {
        return __ListReplace(__layers, _index, _layer);
    }
    
    static SetLayerValues = function(_index, _values)
    {
        return __ListSetValues(__layers, _index, _values);
    }
    
    static GetLayerBounds = function(_index)
    {
        var _layer = GetLayer(_index);
        
        if (_layer == undefined)
        {
            return __bounds;
        }
        
        var _placements = _layer.placements;
        var _worlds = GetBoneWorldMatrices();
        var _min = [ infinity, infinity, infinity ];
        var _max = [ -infinity, -infinity, -infinity ];
        var _found = false;
        
        var _p = 0;
        repeat (array_length(_placements))
        {
            var _placement = _placements[_p];
            var _meshes = GetGameModelMeshes(_placement.model);
            
            if (array_length(_meshes) > 0)
            {
                var _bounds = GetMeshesBounds(_meshes);
                var _bone = _placement.GetAttachBone();
                var _matrix = (_bone >= 0 && _bone < array_length(_worlds)) ? _worlds[_bone] : undefined;
                
                var _c = 0;
                repeat (8)
                {
                    var _x = (_c & 1) ? _bounds.boundsMax[0] : _bounds.boundsMin[0];
                    var _y = (_c & 2) ? _bounds.boundsMax[1] : _bounds.boundsMin[1];
                    var _z = (_c & 4) ? _bounds.boundsMax[2] : _bounds.boundsMin[2];
                    
                    if (_matrix != undefined)
                    {
                        var _tx = _x * _matrix[0] + _y * _matrix[4] + _z * _matrix[8] + _matrix[12];
                        var _ty = _x * _matrix[1] + _y * _matrix[5] + _z * _matrix[9] + _matrix[13];
                        var _tz = _x * _matrix[2] + _y * _matrix[6] + _z * _matrix[10] + _matrix[14];
                        
                        _x = _tx;
                        _y = _ty;
                        _z = _tz;
                    }
                    
                    _min[0] = min(_min[0], _x);
                    _min[1] = min(_min[1], _y);
                    _min[2] = min(_min[2], _z);
                    _max[0] = max(_max[0], _x);
                    _max[1] = max(_max[1], _y);
                    _max[2] = max(_max[2], _z);
                    
                    _c++;
                }
                
                _found = true;
            }
            
            _p++;
        }
        
        return _found ? { boundsMin: _min, boundsMax: _max } : __bounds;
    }
    
    #endregion
    
    #region Placements
    
    static GetPlacementCount = function(_layer)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? array_length(_value.placements) : 0;
    }
    
    static GetPlacement = function(_layer, _index)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? __ListGet(_value.placements, _index) : undefined;
    }
    
    static InsertPlacement = function(_layer, _index, _placement)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? __ListInsert(_value.placements, _index, _placement) : -1;
    }
    
    static AddPlacement = function(_layer, _placement)
    {
        return InsertPlacement(_layer, GetPlacementCount(_layer), _placement);
    }
    
    static RemovePlacement = function(_layer, _index)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? __ListRemove(_value.placements, _index) : undefined;
    }
    
    static RestorePlacement = function(_layer, _record)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? __ListRestore(_value.placements, _record) : -1;
    }
    
    static MovePlacement = function(_layer, _fromIndex, _toIndex)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? __ListMove(_value.placements, _fromIndex, _toIndex) : false;
    }
    
    static ReplacePlacement = function(_layer, _index, _placement)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? __ListReplace(_value.placements, _index, _placement) : undefined;
    }
    
    static SetPlacementValues = function(_layer, _index, _values)
    {
        var _value = GetLayer(_layer);
        return (_value != undefined) ? __ListSetValues(_value.placements, _index, _values) : undefined;
    }
    
    #endregion
    
    #region Lists
    
    static __IsIndex = function(_array, _index)
    {
        return is_numeric(_index) && (_index >= 0) && (_index < array_length(_array));
    }
    
    static __ListGet = function(_array, _index)
    {
        return __IsIndex(_array, _index) ? _array[_index] : undefined;
    }
    
    static __ListInsert = function(_array, _index, _item, _remap = undefined)
    {
        var _count = array_length(_array);
        _index = clamp(_index, 0, _count);
        
        if (_remap != undefined)
        {
            _remap(__InsertMap(_count, _index));
        }
        
        array_insert(_array, _index, _item);
        __BactaModelChanged();
        
        return _index;
    }
    
    static __ListRemove = function(_array, _index, _unlink = undefined, _remap = undefined)
    {
        if (!__IsIndex(_array, _index))
        {
            return undefined;
        }
        
        var _record = {
            index: _index,
            item: _array[_index],
            refs: (_unlink != undefined) ? _unlink(_index) : [  ],
        };
        
        var _count = array_length(_array);
        array_delete(_array, _index, 1);
        
        if (_remap != undefined)
        {
            _remap(__RemoveMap(_count, _index));
        }
        
        __BactaModelChanged();
        
        return _record;
    }
    
    static __ListRestore = function(_array, _record, _remap = undefined, _relink = undefined)
    {
        var _index = __ListInsert(_array, _record.index, _record.item, _remap);
        
        if (_relink != undefined)
        {
            _relink(_index, _record.refs);
        }
        
        return _index;
    }
    
    static __ListMove = function(_array, _fromIndex, _toIndex, _remap = undefined)
    {
        if (!__IsIndex(_array, _fromIndex) || !__IsIndex(_array, _toIndex))
        {
            return false;
        }
        
        if (_fromIndex == _toIndex)
        {
            return true;
        }
        
        if (_remap != undefined)
        {
            _remap(__MoveMap(array_length(_array), _fromIndex, _toIndex));
        }
        
        var _item = _array[_fromIndex];
        array_delete(_array, _fromIndex, 1);
        array_insert(_array, _toIndex, _item);
        
        __BactaModelChanged();
        
        return true;
    }
    
    static __ListReplace = function(_array, _index, _item)
    {
        if (!__IsIndex(_array, _index))
        {
            return undefined;
        }
        
        var _old = _array[_index];
        _array[_index] = _item;
        __BactaModelChanged();
        
        return _old;
    }
    
    static __ListSetValues = function(_array, _index, _values)
    {
        return __IsIndex(_array, _index) ? __SetValues(_array[_index], _values) : undefined;
    }
    
    static __SetValues = function(_target, _values)
    {
        var _old = {  };
        var _names = struct_get_names(_values);
        
        var _i = 0;
        repeat (array_length(_names))
        {
            var _name = _names[_i];
            
            _old[$ _name] = variable_clone(_target[$ _name]);
            _target[$ _name] = variable_clone(_values[$ _name]);
            
            _i++;
        }
        
        __BactaModelChanged();
        
        return _old;
    }
    
    #endregion
    
    #region Index Maps
    
    static __InsertMap = function(_count, _index)
    {
        var _map = array_create(_count, 0);
        
        var _i = 0;
        repeat (_count)
        {
            _map[_i] = (_i < _index) ? _i : _i + 1;
            _i++;
        }
        
        return _map;
    }
    
    static __RemoveMap = function(_count, _index)
    {
        var _map = array_create(_count, 0);
        
        var _i = 0;
        repeat (_count)
        {
            _map[_i] = (_i < _index) ? _i : ((_i == _index) ? -1 : _i - 1);
            _i++;
        }
        
        return _map;
    }
    
    static __MoveMap = function(_count, _fromIndex, _toIndex)
    {
        var _order = array_create(_count, 0);
        
        var _i = 0;
        repeat (_count)
        {
            _order[_i] = _i;
            _i++;
        }
        
        array_delete(_order, _fromIndex, 1);
        array_insert(_order, _toIndex, _fromIndex);
        
        var _map = array_create(_count, 0);
        
        _i = 0;
        repeat (_count)
        {
            _map[_order[_i]] = _i;
            _i++;
        }
        
        return _map;
    }
    
    #endregion
    
    #region Naming
    
    static __GenerateNames = function()
    {
        var _roles = __GetTextureRoles();
        
        var _i = 0;
        repeat (array_length(__textures))
        {
            if (__textures[_i].name == "")
            {
                __textures[_i].name = _roles[_i];
            }
            
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__materials))
        {
            if (__materials[_i].name == "")
            {
                __materials[_i].name = __materials[_i].Describe();
            }
            
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__meshes))
        {
            var _mesh = __meshes[_i];
            
            if (_mesh.name == "")
            {
                var _users = GetMeshUsers(_i);
                
                if (array_length(_users) > 0)
                {
                    var _gameModel = __gameModels[_users[0].gameModel];
                    var _base = (_gameModel.name != "") ? _gameModel.name : $"Game Model {_users[0].gameModel}";
                    
                    _mesh.name = $"{_base} {_users[0].entry}";
                }
                else
                {
                    _mesh.name = $"Mesh {_i}";
                }
            }
            
            _i++;
        }
    }
    
    static __GetTextureRoles = function()
    {
        static _fields = [
            [ "texture", "Albedo" ],
            [ "layer1Texture", "Albedo" ],
            [ "layer2Texture", "Albedo" ],
            [ "layer3Texture", "Albedo" ],
            [ "surfaceTexture", "Normal" ],
            [ "surface2Texture", "Normal" ],
            [ "specularTexture", "Specular" ],
            [ "specular2Texture", "Specular" ],
            [ "shineTexture", "Shine" ],
            [ "envmapTexture", "Cubemap" ],
            [ "vertexFetchTexture", "Texture" ],
            [ "vtfNormalTexture", "Texture" ],
            [ "diffenvTexture", "Texture" ],
            [ "texAnimMap", "Texture" ],
            [ "texAnimCurves", "Texture" ],
        ];
        
        var _count = array_length(__textures);
        var _roles = array_create(_count, "Unused");
        var _priority = array_create(_count, infinity);
        
        var _m = 0;
        repeat (array_length(__materials))
        {
            var _material = __materials[_m];
            
            var _f = 0;
            repeat (array_length(_fields))
            {
                var _index = _material[$ _fields[_f][0]] ?? -1;
                
                if (_index >= 0 && _index < _count && _f < _priority[_index])
                {
                    _priority[_index] = _f;
                    _roles[_index] = _fields[_f][1];
                }
                
                _f++;
            }
            
            _m++;
        }
        
        var _t = 0;
        repeat (_count)
        {
            if (__textures[_t].cubemap)
            {
                _roles[_t] = "Cubemap";
            }
            
            _t++;
        }
        
        return _roles;
    }
    
    #endregion

    #region Read only stuff
    
    static GetInstanceCount = function()
    {
        return array_length(__instances);
    }
    
    static GetInstance = function(_index)
    {
        return __ListGet(__instances, _index);
    }
    
    static IsReadOnly = function()
    {
        return (__type == BACTA_NU20_TYPE_GSC);
    }
    
    #endregion
}