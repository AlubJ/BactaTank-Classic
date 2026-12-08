// Feather disable all

/// @self BactaNU20
function __BactaNU20EmitSkeleton(_model)
{
    var _out = {
        bones: 0,
        bindMatrices: 0,
        inverseBindMatrices: 0,
        overrideMap: 0,
        locatorMap: 0,
        locators: 0,
        layers: 0,
        layerObjects: [  ],
        shadowGroups: 0
    };
    
    // Bones
    var _bones = _model.__bones;
    var _bind = [  ];
    var _inverse = [  ];
    
    var _i = 0;
    repeat (array_length(_bones))
    {
        var _bone = _bones[_i];
        var _fields = __FieldsFromEntity(_bone, _system.__nu20BoneFields);
        
        _fields.name = __String(_bone.name);
        
        var _object = __Emit("CDAT", "bone", 0x60, _system.__nu20BoneFields, _fields);
        
        if (_i == 0)
        {
            _out.bones = __Ref(_object);
        }
        
        _bind = array_concat(_bind, _bone.bindMatrix);
        _inverse = array_concat(_inverse, _bone.inverseBindMatrix);
        
        _i++;
    }
    
    if (array_length(_bones) > 0)
    {
        _out.bindMatrices = __Ref(__EmitData("CDAT", "bindMatrices", _bind, buffer_f32));
        _out.inverseBindMatrices = __Ref(__EmitData("CDAT", "inverseBindMatrices", _inverse, buffer_f32));
    }
    
    var _locators = _model.__locators;
    var _locatorMap = array_create(array_length(_locators), 0);
    
    _i = 0;
    repeat (array_length(_locators))
    {
        _locatorMap[_i] = _i;
        _i++;
    }
    
    _out.overrideMap = __Ref(__EmitData("CDAT", "overrideMap", variable_clone(_model.__overrideBones), buffer_u8, 1));
    _out.locatorMap = __Ref(__EmitData("CDAT", "locatorMap", _locatorMap, buffer_u8, 1));
    
    var _nameBase = _model.__nu20[$ "locatorNameBase"] ?? 0;
    
    if (_nameBase == 0)
    {
        _nameBase = BACTA_NU20_DEFAULT_NAME_BASE;
    }
    
    _nameBase = _nameBase & ~0xFFFF;
    
    _i = 0;
    repeat (array_length(_locators))
    {
        var _locator = _locators[_i];
        var _fields = __FieldsFromEntity(_locator, _system.__nu20LocatorFields);
        
        _fields.name = _nameBase | __StringOffset(_locator.name);
        
        var _object = __Emit("CDAT", "locator", 0x50, _system.__nu20LocatorFields, _fields);
        
        if (_i == 0)
        {
            _out.locators = __Ref(_object);
        }
        
        _i++;
    }
    
    var _layers = _model.__layers;
    
    _i = 0;
    repeat (array_length(_layers))
    {
        var _fields = __BactaFieldsBlank(_system.__nu20LayerFields);
        var _layerName = _layers[_i].GetFileName(_i);
        _fields.name = (_layerName != undefined) ? __String(_layerName) : 0;
        
        var _object = __Emit("CDAT", "layer", 0x14, _system.__nu20LayerFields, _fields);
        array_push(_out.layerObjects, _object);
        
        if (_i == 0)
        {
            _out.layers = __Ref(_object);
        }
        
        _i++;
    }
    
    var _groups = _model.__shadowGroups;
    
    if (array_length(_groups) > 0)
    {
        var _table = _system.__nu20ShadowGroupFields;
        var _records = [  ];
        
        _i = 0;
        repeat (array_length(_groups))
        {
            var _fields = __FieldsFromEntity(_groups[_i], _table);
            
            _fields.ellipseCount = array_length(_groups[_i].ellipses) div 12;
            _fields.cylinderCount = array_length(_groups[_i].cylinders) div 16;
            
            array_push(_records, __Emit("CDAT", "shadowGroup", 0x10, _table, _fields));
            _i++;
        }
        
        var _terminator = __BactaFieldsBlank(_table);
        _terminator.bone = 0xFF;
        __Emit("CDAT", "shadowGroup", 0x10, _table, _terminator);
        
        _i = 0;
        repeat (array_length(_groups))
        {
            var _fields = _records[_i].fields;
            
            if (_fields.ellipseCount > 0)
            {
                _fields.ellipses = __Ref(__EmitData("CDAT", "shadowEllipses", _groups[_i].ellipses, buffer_f32));
            }
            
            if (_fields.cylinderCount > 0)
            {
                _fields.cylinders = __Ref(__EmitData("CDAT", "shadowCylinders", _groups[_i].cylinders, buffer_f32));
            }
            
            _i++;
        }
        
        _out.shadowGroups = __Ref(_records[0]);
    }
    
    __export.skeleton = _out;
}