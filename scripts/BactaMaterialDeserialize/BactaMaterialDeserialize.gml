// Feather disable all

function BactaMaterialDeserialize(_data)
{
    static _system = __BactaSystem();
    
    if (!is_struct(_data) || (_data[$ "magic"] ?? "") != BACTA_MATERIAL_MAGIC)
    {
        __BactaFail("This file isn't a BactaTank material.");
    }
    
    var _version = _data[$ "version"] ?? 0;
    
    if (!is_numeric(_version) || _version < 1 || _version > BACTA_MATERIAL_VERSION)
    {
        __BactaFail($"Material version {_version} isn't supported by BactaTank.");
    }
    
    var _fields = _data[$ "fields"];
    
    if (!is_struct(_fields))
    {
        __BactaFail("The material has no fields.");
    }
    
    if (_version < 2 && is_numeric(_fields[$ "renderPath"]))
    {
        var _packed = _fields.renderPath;
        _fields = variable_clone(_fields);
        _fields.unk98 = _packed & 0xFF;
        _fields.renderPath = (_packed >> 8) & 0xFF;
        _fields.materialSlot = (_packed >> 16) & 0xFF;
        _fields.unk9b = (_packed >> 24) & 0xFF;
    }
    
    var _material = new BactaMaterial();
    var _table = _system.__nu20MaterialFields;
    
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if (_field.type != "ptr" && !(_field[$ "derived"] ?? false) && struct_exists(_fields, _field.name))
        {
            var _value = _fields[$ _field.name];
            var _count = _field[$ "count"] ?? 1;
            
            if (_count == 1)
            {
                if (!is_numeric(_value))
                {
                    __BactaFail($"Material field {_field.name} should be a real.");
                }
                
                _material[$ _field.name] = _value;
            }
            else
            {
                if (!is_array(_value) || array_length(_value) != _count)
                {
                    __BactaFail($"Material field {_field.name} should be an array of {_count} reals.");
                }
                
                var _j = 0;
                repeat (_count)
                {
                    if (!is_numeric(_value[_j]))
                    {
                        __BactaFail($"Material field {_field.name} should be an array of {_count} reals.");
                    }
                    
                    _j++;
                }
                
                _material[$ _field.name] = variable_clone(_value);
            }
        }
        
        _i++;
    }
    
    _material.name = _data[$ "name"] ?? "";
    
    var _sortOverride = _data[$ "sortOverride"] ?? false;
    _material.sortOverride = is_numeric(_sortOverride) ? bool(_sortOverride) : false;
    
    var _renderState = _data[$ "displayRenderState"];
    _material.displayRenderState = is_struct(_renderState) ? variable_clone(_renderState) : {  };
    
    var _vertexAttributes = _data[$ "vertexAttributes"];
    
    if (is_numeric(_vertexAttributes))
    {
        var _morphs = BactaVertexFormatGetAttributes(_material.vertexFormat, _material.textureIndex != -1) & BACTA_VERTEX_MORPHS;
        _material.vertexAttributes = _vertexAttributes | BACTA_VERTEX_POSITION | _morphs;
    }
    else
    {
        _material.vertexAttributes = BactaVertexFormatGetAttributes(_material.vertexFormat, _material.textureIndex != -1);
    }
    
    var _unknown = _data[$ "unknown"];
    _material.unknown = is_struct(_unknown) ? variable_clone(_unknown) : {  };
    
    return _material;
}
