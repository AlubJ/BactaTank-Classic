// Feather disable all

/// @self BactaNU20
function __BactaNU20EmitDisplayScene(_model)
{
    var _nu20 = _model.__nu20;
    var _instances = __BuildInstances(_model);
    var _instanceCount = array_length(_instances);
    var _materialCount = array_length(__export.materials);
    var _boneCount = array_length(_model.__bones);
    var _meshes = _model.__meshes;
    
    __export.instances = _instances;
    __export.items = [  ];
    
    var _layerObjects = __export.skeleton.layerObjects;
    __export.layerSlots = [  ];
    
    var _l = 0;
    repeat (array_length(_layerObjects))
    {
        var _used = false;
        var _static = false;
        
        var _i = 0;
        repeat (_instanceCount)
        {
            if (_instances[_i].layer == _l)
            {
                _used = true;
                _static = _static || (_instances[_i].slot == 0);
            }
            
            _i++;
        }
        
        var _fields = _layerObjects[_l].fields;
        var _slots = { "static": undefined, staticBlend: undefined };
        
        if (_static)
        {
            _slots.static = __EmitPointers("CDAT", "hspecialArray", array_create(_boneCount, 0));
            _fields.static = __Ref(_slots.static);
        }
        
        if (_used)
        {
            _slots.staticBlend = __EmitPointers("CDAT", "hspecialArray", array_create(_boneCount, 0));
            _fields.staticBlend = __Ref(_slots.staticBlend);
        }
        
        array_push(__export.layerSlots, _slots);
        _l++;
    }
    
    // The display scene struct
    var _sceneTable = _system.__nu20DisplaySceneFields;
    var _scene = __BactaFieldsBlank(_sceneTable);
    var _unknown = _nu20[$ "displayScene"] ?? {  };
    var _names = struct_get_names(_unknown);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        _scene[$ _names[_i]] = variable_clone(_unknown[$ _names[_i]]);
        _i++;
    }
    
    __export.displayScene = __Emit("CDAT", "displayScene", 0x90, _sceneTable, _scene);
    var _sceneRef = __Ref(__export.displayScene);
    
    var _segments = [  ];
    var _segment = undefined;
    var _previousClip = undefined;
    var _listItems = array_create(_materialCount, undefined);
    
    var _m = 0;
    repeat (_materialCount)
    {
        var _key = max(__export.materials[_m].fields.sortPriority, 1) - 1;
        
        if (_segment == undefined || _segment.key != _key)
        {
            if (_previousClip != undefined)
            {
                _previousClip.fields.next = __Ref(__EmitItem(0x84, 4));
            }
            
            _segment = { key: _key, firstMaterial: _m, count: 0, first: undefined };
            array_push(_segments, _segment);
            _previousClip = undefined;
        }
        
        var _clip = __EmitItem(0x85, 1);
        
        if (_previousClip != undefined)
        {
            _previousClip.fields.next = __Ref(_clip);
        }
        
        _segment.first ??= _clip;
        _segment.count++;
        _previousClip = _clip;
        
        if (__export.materials[_m].fields.textureIndex != -1)
        {
            __EmitItem(0x87, 0);
            __EmitItem(0x87, 0);
        }
        
        var _materialItem = __EmitItem(0x80, 3);
        _materialItem.fields.next = __Ref(__export.materials[_m]);
        
        _listItems[_m] = { clip: _clip, dynamic: __EmitItem(0x8B, 1) };
        _m++;
    }
    
    if (_previousClip != undefined)
    {
        _previousClip.fields.next = __Ref(__EmitItem(0x84, 4));
    }
    
    __EmitItem(0x87, 0);
    
    var _drawn = array_create(array_length(_meshes), false);
    __export.meshOrder = [  ];
    
    _i = 0;
    repeat (_instanceCount)
    {
        var _j = 0;
        repeat (array_length(_instances[_i].meshes))
        {
            var _index = _instances[_i].meshes[_j];
            
            if (!_drawn[_index])
            {
                _drawn[_index] = true;
                array_push(__export.meshOrder, _index);
            }
            
            _j++;
        }
        
        _i++;
    }
    
    // Geometry calls in reverse geometry order
    __export.geomCalls = array_create(array_length(_meshes), undefined);
    
    var _k = array_length(__export.meshOrder) - 1;
    repeat (array_length(__export.meshOrder))
    {
        var _index = __export.meshOrder[_k];
        
        if (_drawn[_index])
        {
            var _matrixItem = __EmitItem(0x83, 0);
            var _call = __EmitItem(0x82, 0);
            
            __export.geomCalls[_index] = { matrixItem: _matrixItem, call: _call };
        }
        
        _k--;
    }
    
    __EmitItem(0x8E, 0);
    
    var _clipTable = _system.__nu20ClipObjectFields;
    var _clipObjects = [  ];
    var _clipItems = [  ];
    var _clipMaterials = [  ];
    var _counts = [  ];
    var _offsets = [  ];
    
    _i = 0;
    repeat (_instanceCount)
    {
        var _instance = _instances[_i];
        var _entries = _instance.entries;
        
        array_push(_offsets, array_length(_clipItems));
        array_push(_counts, array_length(_entries));
        
        var _j = array_length(_entries) - 1;
        repeat (array_length(_entries))
        {
            var _entry = _entries[_j];
            
            array_push(_clipItems, __export.geomCalls[_entry.mesh].call.index);
            array_push(_clipMaterials, __export.materialIndex[_entry.material]);
            _j--;
        }
        
        var _fields = __BactaFieldsBlank(_clipTable);
        _fields.count = array_length(_entries);
        
        array_push(_clipObjects, __Emit("CDAT", "clipObject", 0x0C, _clipTable, _fields));
        _i++;
    }
    
    var _clipCounts = __EmitData("CDAT", "clipCounts", _counts, buffer_u16);
    var _clipOffsets = __EmitData("CDAT", "clipRuntime", _offsets, buffer_u16);
    var _itemArray = __EmitData("CDAT", "clipItems", _clipItems, buffer_u32);
    var _materialArray = __EmitData("CDAT", "clipMaterials", _clipMaterials, buffer_u32);
    
    _i = 0;
    repeat (_instanceCount)
    {
        _clipObjects[_i].fields.items = __Ref(_itemArray, _offsets[_i] * 4);
        _clipObjects[_i].fields.materials = __Ref(_materialArray, _offsets[_i] * 4);
        _i++;
    }
    
    var _lodRanges = __EmitData("CDAT", "lodRanges", array_create(_instanceCount, 0), buffer_f32);
    var _farClipRanges = __EmitData("CDAT", "farClipRanges", array_create(_instanceCount, 0), buffer_f32);
    var _clipUsed0 = __EmitData("CDAT", "clipUsed0", array_create(__GetMaterialUsedSize(_instanceCount), 0), buffer_u8, 16);
    var _clipUsed1 = __EmitData("CDAT", "clipUsed1", array_create(__GetMaterialUsedSize(_instanceCount), 0), buffer_u8, 16);
    var _materialUsed0 = __EmitData("CDAT", "materialUsed0", array_create(__GetMaterialUsedSize(_materialCount), 0), buffer_u8, 16);
    var _materialUsed1 = __EmitData("CDAT", "materialUsed1", array_create(__GetMaterialUsedSize(_materialCount), 0), buffer_u8, 16);
    
    var _flags = array_create(_instanceCount, 4);
    
    _i = 0;
    repeat (_instanceCount)
    {
        _flags[_i] = _instances[_i].flags;
        _i++;
    }
    
    var _visibility = __EmitData("CDAT", "visibilityFlags", _flags, buffer_u8, 16);
    
    // Display lists, render states and head items
    var _listTable = _system.__nu20DisplayListFields;
    var _lists = [  ];
    var _listRefs = [  ];
    
    _m = 0;
    repeat (_materialCount)
    {
        var _fields = __BactaFieldsBlank(_listTable);
        
        _fields.scene = _sceneRef;
        _fields.materialIndex = _m;
        _fields.materialItem = __Ref(_listItems[_m].clip);
        _fields.dynamicItem = __Ref(_listItems[_m].dynamic);
        _fields.bitfield = 1;
        
        var _list = __Emit("CDAT", "displayList", 0x44, _listTable, _fields);
        
        array_push(_lists, _list);
        array_push(_listRefs, __Ref(_list));
        __export.materials[_m].fields.displayList = __Ref(_list);
        
        _m++;
    }
    
    var _listArray = __EmitPointers("CDAT", "displayListArray", _listRefs);
    
    _m = 0;
    repeat (_materialCount)
    {
        var _state = __BactaNU20RenderStateFor(_model.__materials[__export.materialOrder[_m]].displayRenderState, __file.version);
        _lists[_m].fields.renderState = __Ref(__Emit("CDAT", "renderState", __GetRenderStateSize(), [  ], _state));
        _m++;
    }
    
    _m = 0;
    repeat (_materialCount)
    {
        var _head = __BactaFieldsBlank(_system.__nu20DisplayItemFields);
        _head.itemType = 0x8D;
        _head.itemId = 1;
        
        var _headRef = __Ref(__Emit("CDAT", "displayHeadItem", 0x10, _system.__nu20DisplayItemFields, _head));
        
        _lists[_m].fields.headFirst = _headRef;
        _lists[_m].fields.headLast = _headRef;
        _m++;
    }
    
    // Sort priorities each points at itself at +0x10
    var _sortTable = _system.__nu20SortPriorityFields;
    var _sortFirst = undefined;
    
    _i = 0;
    repeat (array_length(_segments))
    {
        var _segment = _segments[_i];
        var _fields = __BactaFieldsBlank(_sortTable);
        
        _fields.sortKey = _segment.key;
        _fields.items = __Ref(_segment.first);
        _fields.flags = 1;
        _fields.scene = _sceneRef;
        _fields.materialCount = _segment.count;
        _fields.firstMaterial = _segment.firstMaterial;
        
        var _record = __Emit("CDAT", "sortPriority", 0x24, _sortTable, _fields);
        _fields.self = __Ref(_record);
        _sortFirst ??= _record;
        
        _i++;
    }
    
    // Display specials, then one LOD list of a single 0.0
    var _specialTable = _system.__nu20DisplaySpecialFields;
    var _specials = [  ];
    var _identity = [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1];
    var _specialName = __String(_nu20[$ "specialName"] ?? "character");
    
    _i = 0;
    repeat (_instanceCount)
    {
        var _bounds = _model.GetMeshesBounds(_instances[_i].meshes);
        var _min = _bounds.boundsMin;
        var _max = _bounds.boundsMax;
        var _fields = __BactaFieldsBlank(_specialTable);
        
        _fields.instanceMatrix = variable_clone(_identity);
        _fields.localMatrix = variable_clone(_identity);
        _fields.boundsMin = [_min[0], _min[1], _min[2], 1];
        _fields.boundsMax = [_max[0], _max[1], _max[2], 1];
        _fields.sphere = [
            (_min[0] + _max[0]) * 0.5,
            (_min[1] + _max[1]) * 0.5,
            (_min[2] + _max[2]) * 0.5,
            max(_max[0] - _min[0], _max[1] - _min[1], _max[2] - _min[2]) * 0.5
        ];
        _fields.clipObject = __Ref(_clipObjects[_i]);
        _fields.name = _specialName;
        _fields.flags = 6;
        _fields.boundsIndex = _i;
        
        array_push(_specials, __Emit("CDAT", "displaySpecial", 0xD0, _specialTable, _fields));
        _i++;
    }
    
    _i = 0;
    repeat (_instanceCount)
    {
        _specials[_i].fields.lodRanges = __Ref(__EmitData("CDAT", "lodList", [0], buffer_f32));
        _i++;
    }
    
    var _localRenderState = __EmitData("CDAT", "localRenderState", array_create(0x260, 0), buffer_u8, 16);
    var _portalOverrides = __EmitData("CDAT", "portalOverrides", __AllBits(_instanceCount), buffer_u32, 16);
    
    // Texture scrolling needs enabling in the display scene
    var _animated = [  ];
    
    _m = 0;
    repeat (_materialCount)
    {
        var _fields = __export.materials[_m].fields;
        
        if (_fields.scroll0Enable != 0xFFFFFFFF || _fields.scroll1Enable != 0xFFFFFFFF || _fields.scroll2Enable != 0xFFFFFFFF || _fields.scroll3Enable != 0xFFFFFFFF)
        {
            array_push(_animated, _m);
        }
        
        _m++;
    }
    
    var _animationRef = 0;
    
    if (array_length(_animated) > 0)
    {
        var _fields = __BactaFieldsBlank(_system.__nu20MaterialAnimationFields);
        var _set = __Emit("CDAT", "materialAnimation", 0x10, _system.__nu20MaterialAnimationFields, _fields);
        
        _fields.scene = _sceneRef;
        _fields.count = array_length(_animated);
        _fields.indices = __Ref(__EmitData("CDAT", "materialAnimationIndices", _animated, buffer_u32));
        
        _animationRef = __Ref(_set);
    }
    
    var _platformScratch = __EmitData("CDAT", "platformScratch", array_create(0x80, 0), buffer_u8);
    
    var _fades = __EmitData("FDNS", "fadeRanges", array_create(_instanceCount * 2, 0), buffer_f32);
    var _clipBounds = array_create(_instanceCount * 8, 0);
    
    _i = 0;
    repeat (_instanceCount)
    {
        _clipBounds[_i * 8 + 7] = 1;
        _i++;
    }
    
    __export.clipBounds = __EmitData("BNDS", "clipBounds", _clipBounds, buffer_f32);
    
    _scene.name = __String(_nu20[$ "displaySceneName"] ?? "");
    _scene.itemCount = array_length(__export.items);
    _scene.items = __Ref(__export.items[0]);
    _scene.fadeRanges = __Ref(_fades);
    _scene.clipObjectCount = _instanceCount;
    _scene.clipObjects = (_instanceCount > 0) ? __Ref(_clipObjects[0]) : 0;
    _scene.clipCounts = __Ref(_clipCounts);
    _scene.clipRuntime = __Ref(_clipOffsets);
    _scene.runtime20 = __Ref(_itemArray);
    _scene.runtime24 = __Ref(_materialArray);
    _scene.lodRanges = __Ref(_lodRanges);
    _scene.farClipRanges = __Ref(_farClipRanges);
    _scene.clipUsed0 = __Ref(_clipUsed0);
    _scene.clipUsed1 = __Ref(_clipUsed1);
    _scene.clipBounds = __Ref(__export.clipBounds);
    _scene.visibilityFlags = __Ref(_visibility);
    _scene.materialCount = _materialCount;
    _scene.displayLists = __Ref(_listArray);
    _scene.materialUsed0 = __Ref(_materialUsed0);
    _scene.materialUsed1 = __Ref(_materialUsed1);
    _scene.sortPriorityCount = array_length(_segments);
    _scene.sortPriorities = (_sortFirst != undefined) ? __Ref(_sortFirst) : 0;
    _scene.specialCount = _instanceCount;
    _scene.specials = (_instanceCount > 0) ? __Ref(_specials[0]) : 0;
    _scene.flags = _nu20[$ "displaySceneFlags"] ?? 0x4000;
    _scene.platformScratch = __Ref(_platformScratch);
    _scene.localRenderState = __Ref(_localRenderState);
    _scene.portalOverrides = __Ref(_portalOverrides);
    _scene.materialAnimations = _animationRef;
    _scene.clipObjectCount2 = _instanceCount;
    
    __export.specials = _specials;
}