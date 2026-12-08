// Feather disable all

function BactaMesh() constructor
{
    static _system = __BactaSystem();
    
    __BactaFieldsInit(self, _system.__nu20GeometryFields);
    
    __gpu = undefined;
    __gpuDirty = true;
    
    name = "";
    vertices = {  };
    indices = [  ];
    dynamicBuffers = [  ];
    path = "";
    
    static GetTriangleCount = function()
    {
        var _count = array_length(indices);
        return (primitiveType == 6) ? max(0, _count - 2) : (_count div 3);
    }
    
    static GetShapeCount = function()
    {
        return array_length(dynamicBuffers);
    }
    
    static GetAttributes = function()
    {
        static _order = [ "position", "normal", "tangent", "binormal", "color0", "color1", "uv0", "uv1", "uv2", "uv3", "blendWeights", "blendIndices", "extra0", "extra1" ];
        
        var _names = [  ];
        
        var _i = 0;
        repeat (array_length(_order))
        {
            var _array = vertices[$ _order[_i]];
            
            if (is_array(_array) && array_length(_array) > 0)
            {
                array_push(_names, _order[_i]);
            }
            
            _i++;
        }
        
        return _names;
    }
    
    static Clone = function()
    {
        var _clone = new BactaMesh();
        var _table = _system.__nu20GeometryFields;
        
        var _i = 0;
        repeat (array_length(_table))
        {
            var _field = _table[_i];
            
            if (_field.type != "ptr")
            {
                _clone[$ _field.name] = variable_clone(self[$ _field.name]);
            }
            
            _i++;
        }
        
        _clone.name = name;
        _clone.vertexCount = vertexCount;
        _clone.vertices = variable_clone(vertices);
        _clone.indices = variable_clone(indices);
        _clone.dynamicBuffers = variable_clone(dynamicBuffers);
        
        return _clone;
    }
    
    static Destroy = function()
    {
        if (__gpu != undefined)
        {
            __gpu.Release();
        }
    }
}