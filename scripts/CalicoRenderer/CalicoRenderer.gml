// Feather disable all

function CalicoRenderer(_camera) constructor
{
    static _system = __CalicoSystem();
    
    __camera = _camera;
    
    __staticMeshes = [  ];
    __order = undefined;
    __staticItems = [  ];
    __dynamicItems = [  ];
    
    __layersVisible = [  ];
    __lightDirection = undefined;
    __time = undefined;
    __changed = true;
    
    __scene = new CalicoScene();
    __sceneRevision = -1;
    
    __drawModel = undefined;
    __drawWorlds = [  ];
    __drawSkins = [  ];
    __skinPalette = array_create(8 * 16, 0);
    
    __shapeRevision = -1;
    __poseRevision = -1;
    __usePose = true;
    __useShapes = true;
    
    __culled = 0;
    
    static PushStaticModel = function(_model)
    {
        var _l = 0;
        repeat (_model.GetLayerCount())
        {
            PushStaticLayer(_model, _l);
            _l++;
        }
        
        var _i = 0;
        repeat (_model.GetInstanceCount())
        {
            var _instance = _model.GetInstance(_i);
            PushStaticGameModel(_model, _instance.gameModel, -1, -1, _instance.matrix);
            _i++;
        }
    }
    
    static PushStaticMesh = function(_model, _meshIndex, _material = -1)
    {
        var _mesh = _model.GetMesh(_meshIndex);
        
        if (_mesh == undefined)
        {
            return;
        }
        
        array_push(__staticMeshes, {
            model: _model,
            mesh: _mesh,
            material: _material,
            layer: -1,
            bone: -1,
            gameModel: -1,
            entry: 0,
        });
        
        __changed = true;
        __order = undefined;
    }
    
    static PushStaticLayer = function(_model, _layerIndex)
    {
        var _layer = _model.GetLayer(_layerIndex);
        
        if (_layer == undefined)
        {
            return;
        }
        
        var _placements = _layer.placements;
        
        var _p = 0;
        repeat (array_length(_placements))
        {
            var _placement = _placements[_p];
            PushStaticGameModel(_model, _placement.model, _layerIndex, _placement.GetAttachBone());
            _p++;
        }
    }
    
    static PushStaticGameModel = function(_model, _index, _layer = -1, _bone = -1, _matrix = undefined)
    {
        var _gameModel = _model.GetGameModel(_index);
        
        if (_gameModel == undefined)
        {
            return;
        }
        
        var _entries = _gameModel.entries;
        
        var _e = 0;
        repeat (array_length(_entries))
        {
            var _entry = _entries[_e];
            var _mesh = _model.GetMesh(_entry.mesh);
            
            if (_mesh != undefined)
            {
                array_push(__staticMeshes, {
                    model: _model,
                    mesh: _mesh,
                    material: _entry.material,
                    layer: _layer,
                    bone: _bone,
                    matrix: _matrix,
                    gameModel: _index,
                    entry: _e,
                });
            }
            
            _e++;
        }
        
        __changed = true;
        __order = undefined;
    }
    
    static PushStaticItem = function(_item)
    {
        array_push(__staticItems, _item);
        __changed = true;
    }
    
    static PushDynamicItem = function(_item)
    {
        array_push(__dynamicItems, _item);
    }
    
    static FlushStatic = function()
    {
        __staticMeshes = [  ];
        __staticItems = [  ];
        __changed = true;
        __order = undefined;
    }
    
    static SetLayerVisible = function(_layer, _visible)
    {
        if (_layer < 0)
        {
            return;
        }
        
        repeat (_layer + 1 - array_length(__layersVisible))
        {
            array_push(__layersVisible, true);
        }
        
        if (__layersVisible[_layer] != _visible)
        {
            __layersVisible[_layer] = _visible;
            __changed = true;
        }
    }
    
    static GetLayerVisible = function(_layer)
    {
        if (_layer < 0)
        {
            return true;
        }
        
        return (_layer < array_length(__layersVisible)) ? __layersVisible[_layer] : true;
    }
    
    static SetLightDirection = function(_direction)
    {
        __lightDirection = _direction;
        __changed = true;
    }
    
    static SetTime = function(_seconds)
    {
        __time = _seconds;
        __changed = true;
    }
    
    static ResetLayerVisibility = function()
    {
        __layersVisible = [  ];
        __changed = true;
    }
    
    static SetScene = function(_scene)
    {
        __scene = _scene;
        __sceneRevision = -1;
    }
    
    static GetScene = function ()
    {
        return __scene;
    }
    
    static SetPoseEnabled = function(_enabled)
    {
        if (__usePose != _enabled)
        {
            __usePose = _enabled;
            __changed = true;
        }
    }
    
    static SetShapesEnabled = function(_enabled)
    {
        if (__useShapes != _enabled)
        {
            __useShapes = _enabled;
            __changed = true;
        }
    }
    
    static __GetEntryMaterial = function(_entry)
    {
        static _fallback = new BactaMaterial();
        
        return _entry.model.GetMaterial(_entry.material) ?? _fallback;
    }
    
    static __DrawStaticMesh = function(_entry, _material)
    {
        static _identity = matrix_build_identity();
        
        var _mesh = _entry.mesh;
        
        CalicoMeshSync(_mesh);
        
        _entry.drawnRevision = _mesh[$ "__gpuRevision"] ?? 0;
        
        if (_mesh.__gpu == undefined)
        {
            return;
        }
        
        if (_entry.model != __drawModel)
        {
            __drawModel = _entry.model;
            __drawWorlds = __usePose ? CalicoPoseGetWorlds(__drawModel) : __drawModel.GetBoneWorldMatrices();
            __drawSkins = __GetSkinMatrices(__drawModel, __drawWorlds);
        }
        
        var _skinned = _material.IsSkinned() && array_length(__drawSkins) > 0;
        var _world = _identity;
        var _matrix = _entry[$ "matrix"];
        
        if (_matrix != undefined)
        {
            _world = _matrix;
        }
        else if (!_skinned && _entry.bone >= 0 && _entry.bone < array_length(__drawWorlds))
        {
            _world = __drawWorlds[_entry.bone];
        }
        
        var _interface = _system.__interfaces[$ CALICO_INTERFACE_MATERIAL];
        
        _interface.SetMaterial(_entry.model, _material);
        _interface.DrawMesh(_mesh, _world, _skinned ? __GetSkinPalette(_mesh) : undefined, __useShapes);
    }
    
    static __GetSkinMatrices = function(_model, _worlds)
    {
        var _count = array_length(_worlds);
        var _skins = array_create(_count, undefined);
        
        var _i = 0;
        repeat (_count)
        {
            _skins[_i] = matrix_multiply(_model.GetBone(_i).inverseBindMatrix, _worlds[_i]);
            _i++;
        }
        
        return _skins;
    }
    
    static __GetSkinPalette = function(_mesh)
    {
        static _identity = matrix_build_identity();
        
        var _bones = _mesh.bones;
        var _count = array_length(__drawSkins);
        
        var _s = 0;
        repeat (8)
        {
            var _bone = _bones[_s];
            var _matrix = (_bone < _count) ? __drawSkins[_bone] : _identity;
            
            array_copy(__skinPalette, _s * 16, _matrix, 0, 16);
            
            _s++;
        }
        
        return __skinPalette;
    }
    
    static __IsChanged = function()
    {
        if (__changed || __camera.__changed || array_length(__dynamicItems) > 0)
        {
            return true;
        }
        
        if (__scene.GetRevision() != __sceneRevision)
        {
            return true;
        }
        
        if (__useShapes && _system.__shapeRevision != __shapeRevision)
        {
            return true;
        }
        
        if (__usePose && _system.__poseRevision != __poseRevision)
        {
            return true;
        }
        
        var _i = 0;
        repeat (array_length(__staticMeshes))
        {
            var _entry = __staticMeshes[_i];
            
            if (GetLayerVisible(_entry.layer))
            {
                if (_entry.mesh.__gpuDirty || (_entry[$ "drawnRevision"] ?? -1) != (_entry.mesh[$ "__gpuRevision"] ?? 0))
                {
                    return true;
                }
            }
            
            _i++;
        }
        
        var _model = undefined;
        
        _i = 0;
        repeat (array_length(__staticMeshes))
        {
            var _entryModel = __staticMeshes[_i].model;
            
            if (_entryModel != _model)
            {
                _model = _entryModel;
                
                var _t = 0;
                repeat (_model.GetTextureCount())
                {
                    if (_model.GetTexture(_t).__gpuDirty)
                    {
                        return true;
                    }
                    
                    _t++;
                }
            }
            
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__staticMeshes))
        {
            var _entry = __staticMeshes[_i];
            
            if (GetLayerVisible(_entry.layer) && __GetEntryMaterial(_entry).IsScrolling())
            {
                return true;
            }
            
            _i++;
        }
        
        _i = 0;
        repeat (array_length(__staticItems))
        {
            var _material = __staticItems[_i][$ "material"];
            
            if (_material != undefined && _material.IsScrolling())
            {
                return true;
            }
            
            _i++;
        }
        
        return false;
    }
    
    static __Draw = function(_viewProjection, _width, _height)
    {
        var _view = __camera.GetView();
        
        var _frame = {
            viewProjection: _viewProjection,
            viewportSize: [ _width, _height ],
            view: _view,
            lightDirection: __lightDirection ?? __camera.GetForward(),
            time: __time ?? (current_time / 1000),
            scene: __scene.__GetUniforms(_view),
        };
        
        __sceneRevision = __scene.GetRevision();
        __shapeRevision = _system.__shapeRevision;
        __poseRevision = _system.__poseRevision;
        
        var _interfaces = _system.__interfaces;
        var _material = _interfaces[$ CALICO_INTERFACE_MATERIAL];
        
        var _names = struct_get_names(_interfaces);
        
        var _i = 0;
        repeat (array_length(_names))
        {
            _interfaces[$ _names[_i]].SetFrame(_frame);
            _i++;
        }
        
        var _identity = matrix_build_identity();
        var _model = undefined;
        var _worlds = [  ];
        
        __drawModel = undefined;
        __drawWorlds = [  ];
        __drawSkins = [  ];
        
        var _oldView = matrix_get(matrix_view);
        var _oldProjection = matrix_get(matrix_projection);
        
        matrix_set(matrix_view, __camera.GetView());
        matrix_set(matrix_projection, __camera.GetProjection());
        
        var _draws = [  ];
        var _order = __GetDrawOrder();
        
        __culled = 0;
        
        _i = 0;
        repeat (array_length(_order))
        {
            var _entry = _order[_i];
            var _visible = GetLayerVisible(_entry.layer);
            
            if (_visible && _entry[$ "matrix"] != undefined)
            {
                var _bounds = __GetEntryWorldBounds(_entry);
                var _center = _bounds.center;
                
                if (!sphere_is_visible(_center[0], _center[1], _center[2], _bounds.radius))
                {
                    _visible = false;
                    __culled++;
                }
            }
            
            if (_visible)
            {
                // The game draws by sort priority first, then by material index, and finally by the order that they're queued by the renderer.
                // BactaTank will probably never match the exact draw priority.
                var _material = __GetEntryMaterial(_entry);
                array_push(_draws, { entry: _entry, material: _material, priority: max(_material.GetSortPriority(), 1) - 1 });
            }
            
            _i++;
        }
        
        matrix_set(matrix_view, _oldView);
        matrix_set(matrix_projection, _oldProjection);
        
        array_sort(_draws, function (_a, _b)
        {
            if (_a.priority != _b.priority)
            {
                return (_a.priority < _b.priority) ? -1 : 1;
            }
            
            if (_a.entry.material != _b.entry.material)
            {
                return (_a.entry.material < _b.entry.material) ? -1 : 1;
            }
            
            return (_a.entry.index < _b.entry.index) ? -1 : 1;
        });
        
        _i = 0;
        repeat (array_length(_draws))
        {
            __DrawStaticMesh(_draws[_i].entry, _draws[_i].material);
            _i++;
        }
        
        __DrawItems(__staticItems, false);
        __DrawItems(__dynamicItems, false);
        __DrawItems(__staticItems, true);
        __DrawItems(__dynamicItems, true);
        
        __dynamicItems = [  ];
        __changed = false;
    }
    
    static __DrawItems = function(_items, _overlay)
    {
        var _interfaces = _system.__interfaces;
        
        var _i = 0;
        repeat (array_length(_items))
        {
            var _item = _items[_i];
            
            if ((_item[$ "overlay"] ?? false) == _overlay)
            {
                var _name = (_item[$ "material"] != undefined) ? CALICO_INTERFACE_MATERIAL : (_item[$ "interface"] ?? CALICO_INTERFACE_WIRE);
                var _interface = _interfaces[$ _name];
                
                if (_interface != undefined)
                {
                    _interface.DrawItem(_item);
                }
            }
            
            _i++;
        }
    }
    
    static __GetDrawOrder = function()
    {
        if (__order != undefined)
        {
            return __order;
        }
        
        var _count = array_length(__staticMeshes);
        var _groups = {  };
        
        __order = array_create(_count, undefined);
        
        var _i = 0;
        repeat (_count)
        {
            var _entry = __staticMeshes[_i];
            _entry.index = _i;
            _entry.group = _i;
            
            if (_entry.gameModel >= 0)
            {
                var _key = string(_entry.gameModel);
                
                if (!struct_exists(_groups, _key))
                {
                    _groups[$ _key] = _i;
                }
                
                _entry.group = _groups[$ _key];
            }
            
            __order[_i] = _entry;
            _i++;
        }
        
        array_sort(__order, function (_a, _b)
        {
            if (_a.group != _b.group)
            {
                return _a.group - _b.group;
            }
            
            if (_a.entry != _b.entry)
            {
                return _a.entry - _b.entry;
            }
            
            return _a.index - _b.index;
        });
        
        return __order;
    }
    
    static __GetEntryWorldBounds = function(_entry)
    {
        var _revision = _entry.mesh[$ "__gpuRevision"] ?? 0;
        var _cache = _entry[$ "worldBounds"];
        
        if (_cache != undefined && _cache.revision == _revision)
        {
            return _cache;
        }
        
        var _local = __CalicoMeshBounds(_entry.mesh);
        var _m = _entry.matrix;
        var _c = _local.center;
        var _e = _local.extent;
        
        _cache = {
            revision: _revision,
            center: [
                _c[0] * _m[0] + _c[1] * _m[4] + _c[2] * _m[8] + _m[12],
                _c[0] * _m[1] + _c[1] * _m[5] + _c[2] * _m[9] + _m[13],
                _c[0] * _m[2] + _c[1] * _m[6] + _c[2] * _m[10] + _m[14],
            ],
            extent: [
                _e[0] * abs(_m[0]) + _e[1] * abs(_m[4]) + _e[2] * abs(_m[8]),
                _e[0] * abs(_m[1]) + _e[1] * abs(_m[5]) + _e[2] * abs(_m[9]),
                _e[0] * abs(_m[2]) + _e[1] * abs(_m[6]) + _e[2] * abs(_m[10]),
            ],
        };
        
        _cache.radius = sqrt(_cache.extent[0] * _cache.extent[0] + _cache.extent[1] * _cache.extent[1] + _cache.extent[2] * _cache.extent[2]);
        
        return _cache;
    }
    
    static GetStaticCount = function()
    {
        return array_length(__staticMeshes);
    }
    
    static GetCulledCount = function()
    {
        return __culled;
    }
}