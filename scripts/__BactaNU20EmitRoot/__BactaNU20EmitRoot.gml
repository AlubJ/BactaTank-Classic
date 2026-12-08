// Feather disable all

/// @self BactaNU20
function __BactaNU20EmitRoot(_model)
{
    var _skeleton = __export.skeleton;
    var _nu20 = _model.__nu20;
    var _table = __GetRootFields();
    
    var _instanceIds = __EmitData("INID", "instanceIds", [  ], buffer_u16);
    
    var _vertexBufferCount = array_length(__encode.vertexBuffers);
    var _vertexSlots = __EmitData("VBIB", "vertexBufferSlots", array_create(_vertexBufferCount, 0xABABABAB), buffer_u32);
    var _indexSlots = __EmitData("VBIB", "indexBufferSlots", [0xABABABAB], buffer_u32);
    
    var _sali = __export.blocks[$ "SALI"];
    var _raw = variable_clone(_nu20[$ "unknown1E8"] ?? { unk_000: [1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0] });
    
    _raw.ptr_00C = __Ref(_sali);
    _raw.ptr_010 = __Ref(_sali);
    
    // Gotta fill in the gaps or omit them
    var _upgrade = (__file.version >= 3 && _model.__version < 3);
    var _downgrade = (__file.version < 3 && _model.__version >= 3);
    
    if (_upgrade || _downgrade)
    {
        __BactaNU20GapSet(_raw, 0x00, [ _upgrade ? 2 : 1 ]);
    }
    
    var _rawObject = __Emit("raw", "unknown1E8", 0x20, [  ], _raw);
    
    _sali.header = [[buffer_u32, 0], [buffer_u32, (__file.version >= 2) ? 2 : 1]];
    
    var _dyno = __EmitData("DYNO", "dyno", variable_clone(_nu20[$ "dyno"] ?? array_create(0x70, 0)), buffer_u8);
    
    var _fields = __BactaFieldsBlank(_table);
    var _unknown = _nu20[$ "root"] ?? {  };
    var _names = struct_get_names(_unknown);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        _fields[$ _names[_i]] = variable_clone(_unknown[$ _names[_i]]);
        _i++;
    }
    
    // v2 and v4 roots have different null pointers and a version at 0x1F4
    if (_upgrade)
    {
        struct_remove(_fields, "ptr_100");
        struct_remove(_fields, "ptr_104");
        struct_remove(_fields, "ptr_1EC");
        struct_remove(_fields, "ptr_1F8");
        
        _fields.ptr_1D4 = 0;
        _fields.ptr_208 = 0;
        _fields.ptr_20C = 0;
        
        __BactaNU20GapSet(_fields, 0x1F4, [ 4, 0, 0, 0 ]);
    }
    else if (_downgrade)
    {
        struct_remove(_fields, "ptr_1D4");
        struct_remove(_fields, "ptr_208");
        struct_remove(_fields, "ptr_20C");
        
        _fields.ptr_100 = 0;
        _fields.ptr_104 = 0;
        _fields.ptr_1EC = 0;
        _fields.ptr_1F8 = 0;
        
        __BactaNU20GapSet(_fields, 0x1F4, [ 2, 0, 0, 0 ]);
    }
    
    var _toVersion1 = (__file.version < 2);
    var _fromVersion1 = (_model.__version < 2);
    
    if (_toVersion1)
    {
        __BactaNU20GapSet(_fields, 0x1F4, [ 0, 0, 0, 0 ]);
        _fields.ptr_1F0 = 0;
        _fields.ptr_1F4 = 0;
    }
    else if (_fromVersion1)
    {
        struct_remove(_fields, "ptr_1F0");
        struct_remove(_fields, "ptr_1F4");
        
        if (__file.version < 3)
        {
            struct_remove(_fields, "ptr_208");
            __BactaNU20GapSet(_fields, 0x1F4, [ 2, 0, 0, 0 ]);
        }
    }
    
    __export.root = __Emit("GSNH", "root", __GetRootSize(), _table, _fields);
    
    var _materialRefs = [  ];
    
    _i = 0;
    repeat (array_length(__export.materials))
    {
        array_push(_materialRefs, __Ref(__export.materials[_i]));
        _i++;
    }
    
    var _materials = __EmitPointers("GSNH", "materialArray", _materialRefs);
    var _textureIds = __EmitData("GSNH", "textureIds", array_create(array_length(__export.textureSlots), 0), buffer_u32);
    var _textures = __EmitPointers("GSNH", "textureArray", __export.textureSlots);
    
    __export.materialArray = _materials;
    
    var _native = __Emit("GSNH", "nativeScene", 0x20, _system.__nu20NativeSceneFields, __BactaFieldsBlank(_system.__nu20NativeSceneFields));
    
    var _geometryRefs = [  ];
    
    _i = 0;
    repeat (array_length(__export.geometryList))
    {
        array_push(_geometryRefs, __Ref(__export.geometryList[_i]));
        _i++;
    }
    
    var _geometries = __EmitPointers("GSNH", "geometryArray", _geometryRefs);
    var _faceOns = __EmitPointers("GSNH", "faceOnArray", [  ]);
    
    var _nativeFields = _native.fields;
    _nativeFields.vertexBufferCount = _vertexBufferCount;
    _nativeFields.vertexBufferSlots = __Ref(_vertexSlots);
    _nativeFields.indexBufferCount = 1;
    _nativeFields.indexBufferSlots = __Ref(_indexSlots);
    _nativeFields.geometries = __Ref(_geometries);
    _nativeFields.geometryCount = array_length(__export.geometryList);
    _nativeFields.faceOns = __Ref(_faceOns);
    _nativeFields.faceOnCount = 0;
    
    // Root fields
    var _bounds = _model.__bounds;
    
    _fields.textureIds = __Ref(_textureIds);
    _fields.textureCount = array_length(__export.textureSlots);
    _fields.textures = __Ref(_textures);
    _fields.materials = __Ref(_materials);
    _fields.materialCount = array_length(__export.materials);
    
    _fields.splineCount = 0;
    _fields.splines = __Ref(_native);
    _fields.nameTable = __Ref(__export.strings.object);
    _fields.instanceIds = __Ref(_instanceIds);
    _fields.instanceIdCount = 0;
    
    _fields.dyno = __Ref(_dyno);
    _fields.unknown164 = _nu20[$ "rootGarbage"] ?? 0;
    
    _fields.boneCount = array_length(_model.__bones);
    _fields.bones = _skeleton.bones;
    _fields.bindMatrices = _skeleton.bindMatrices;
    _fields.inverseBindMatrices = _skeleton.inverseBindMatrices;
    _fields.overrideMapCount = array_length(_model.__overrideBones);
    _fields.overrideMap = _skeleton.overrideMap;
    _fields.locatorCount = array_length(_model.__locators);
    _fields.locators = _skeleton.locators;
    _fields.locatorMapCount = array_length(_model.__locators);
    _fields.locatorMap = _skeleton.locatorMap;
    _fields.layerCount = array_length(_model.__layers);
    _fields.layers = _skeleton.layers;
    _fields.shadowGroups = _skeleton.shadowGroups;
    
    _fields.unknown1A0 = _bounds.unknown1A0;
    _fields.sphereRadius = _bounds.sphereRadius;
    _fields.sphereYOffset = _bounds.sphereYOffset;
    _fields.boundsMin = variable_clone(_bounds.boundsMin);
    _fields.boundsMax = variable_clone(_bounds.boundsMax);
    _fields.cylinderYOffset = _bounds.cylinderYOffset;
    _fields.cylinderHeight = _bounds.cylinderHeight;
    _fields.cylinderRadius = _bounds.cylinderRadius;
    
    _fields.nativeScene = __Ref(_native);
    _fields.animationEndFrames = __Ref(_sali, 0x10);
    _fields.animationEndFrameCount = 0;
    _fields.unknown1E8 = __Ref(_rawObject);
    _fields.selfPointer = (__file.version >= 3) ? __Ref(__export.root) : 0;
    
    // Version 1 points 0x208 at the first material
    if (_toVersion1)
    {
        _fields.ptr_208 = (array_length(__export.materials) > 0) ? __Ref(__export.materials[0]) : 0;
    }
}