// Feather disable all

function BactaMaterial() constructor
{
    static _system = __BactaSystem();
    
    __BactaFieldsInit(self, _system.__nu20MaterialFields);
    
    __gpu = undefined;
    __gpuDirty = true;
    
    name = "";
    sortOverride = false; // can override the sort priority of a material
    vertexAttributes = BACTA_VERTEX_DEFAULT;
    displayRenderState = {  };
    path = "";
    
    #region Lifetime
    
    static Destroy = function()
    {
        if (__gpu != undefined)
        {
            __gpu.Release();
        }
    }
    
    static Clone = function()
    {
        var _clone = new BactaMaterial();
        var _table = _system.__nu20MaterialFields;
        
        _clone.name = name;
        
        var _i = 0;
        repeat (array_length(_table))
        {
            var _field = _table[_i];
            
            if (_field.type != "ptr" && !(_field[$ "derived"] ?? false))
            {
                _clone[$ _field.name] = variable_clone(self[$ _field.name]);
            }
            
            _i++;
        }
        
        _clone.sortOverride = sortOverride;
        _clone.vertexAttributes = vertexAttributes;
        _clone.displayRenderState = variable_clone(displayRenderState);
        _clone.unknown = variable_clone(unknown);
        
        return _clone;
    }
    
    #endregion
    
    #region Getters
    
    static GetVertexFormat = function()
    {
        return BactaVertexFormatSetAttributes(vertexFormat, textureIndex != -1, vertexAttributes);
    }
    
    static GetVertexLayout = function()
    {
        return BactaVertexFormatGetLayout(GetVertexFormat(), textureIndex != -1);
    }
    
    static GetSortPriority = function()
    {
        if (sortOverride)
        {
            return sortPriority;
        }
        
        return ((renderState & 0xF) != 0) ? 2 : 0;
    }
    
    static IsScrolling = function()
    {
        return (scroll0Enable != 0xFFFFFFFF || scroll1Enable != 0xFFFFFFFF || scroll2Enable != 0xFFFFFFFF || scroll3Enable != 0xFFFFFFFF);
    }
    
    static IsSkinned = function()
    {
        var _format = GetVertexFormat();
        
        return ((_format & (0x8000 | 0x4000)) != 0) && ((_format & (0x20000 | 0x10000)) != 0);
    }
    
    static Describe = function()
    {
        static _blendNames = { b0: "", b1: "Alpha", b2: "Additive", b3: "Darken", b10: "Cutout", b13: "Depth Only" };
        
        var _bits = BactaMaterialGetBits();
        var _shader = _bits.shaderFlags;
        var _parts = [  ];
        
        if (_shader.Has(shaderFlags, "LIGHTING_GOOCH"))
        {
            array_push(_parts, "Gooch");
        }
        else if (_shader.Has(shaderFlags, "LIGHTING_ANISO"))
        {
            array_push(_parts, "Aniso");
        }
        else if (_shader.Has(shaderFlags, "LIGHTING_PHONG"))
        {
            array_push(_parts, "Phong");
        }
        else if (_shader.Has(shaderFlags, "PRELIT"))
        {
            array_push(_parts, "Unlit");
        }
        else
        {
            array_push(_parts, "Lambert");
        }
        
        if (_shader.Has(shaderFlags, "SURFACE_PARALLAX_MAP"))
        {
            array_push(_parts, "Parallax");
        }
        else if (_shader.Has(shaderFlags, "SURFACE_NORMAL_MAP"))
        {
            array_push(_parts, "Normal");
        }
        
        if (_shader.Has(shaderFlags, "ENVMAP_CUBE"))
        {
            array_push(_parts, "Cubemap");
        }
        else if (_shader.Has(shaderFlags, "PS2_SHINEMAP"))
        {
            array_push(_parts, "Shine");
        }
        
        array_push(_parts, (textureIndex != -1) ? "Textured" : "Colored");
        
        var _blend = _blendNames[$ $"b{_bits.renderState.Get(renderState, "BLEND")}"] ?? "";
        
        if (_blend != "")
        {
            array_push(_parts, _blend);
        }
        
        return string_join_ext(" ", _parts);
    }
    
    #endregion
    
    #region Texture References
    
    static GetTextureFields = function()
    {
        return BactaMaterialGetTextureFields();
    }
    
    static ValidateTextureRefs = function(_textureCount)
    {
        var _fields = BactaMaterialGetTextureFields();
        var _cleared = 0;
        
        var _i = 0;
        repeat (array_length(_fields))
        {
            var _value = self[$ _fields[_i]];
            
            if (_value >= _textureCount || _value < -1)
            {
                self[$ _fields[_i]] = -1;
                _cleared++;
            }
            
            _i++;
        }
        
        return _cleared;
    }
    
    #endregion
    
    #region Serialisation
    
    static Serialize = function()
    {
        var _fields = {  };
        var _table = _system.__nu20MaterialFields;
        
        var _i = 0;
        repeat (array_length(_table))
        {
            var _field = _table[_i];
            
            if (_field.type != "ptr" && !(_field[$ "derived"] ?? false))
            {
                _fields[$ _field.name] = variable_clone(self[$ _field.name]);
            }
            
            _i++;
        }
        
        _fields.vertexFormat = GetVertexFormat();
        
        return {
            magic: BACTA_MATERIAL_MAGIC,
            version: BACTA_MATERIAL_VERSION,
            name: name,
            fields: _fields,
            sortOverride: sortOverride,
            vertexAttributes: vertexAttributes,
            displayRenderState: variable_clone(displayRenderState),
            unknown: variable_clone(unknown),
        };
    }
    
    static Save = function(_path)
    {
        var _json = json_stringify(Serialize(), true);
        
        var _buffer = buffer_create(string_byte_length(_json), buffer_fixed, 1);
        buffer_write(_buffer, buffer_text, _json);
        buffer_save(_buffer, _path);
        buffer_delete(_buffer);
    }
    
    #endregion
}