// Feather disable all

function BactaMeshDeserialize(_data)
{
    static _attributes = __BactaVertexAttributes();
    
    if (!is_struct(_data))
    {
        __BactaFail("This mesh is damaged.");
    }
    
    var _mesh = new BactaMesh();
    
    // General
    var _name = _data[$ "name"] ?? "";
    
    if (!is_string(_name))
    {
        _name = "Imported mesh";
    }
    
    _mesh.name = _name;
    
    var _primitiveType = _data[$ "primitiveType"];
    
    if (!is_numeric(_primitiveType))
    {
        _primitiveType = 6;
    }
    
    _mesh.primitiveType = _primitiveType;
    
    var _vertexCount = _data[$ "vertexCount"];
    
    if (!is_numeric(_vertexCount) || _vertexCount < 1 || _vertexCount > 65535)
    {
        __BactaFail("This mesh's vertex count exceeds game bounds 1-65535");
    }
    
    _mesh.vertexCount = _vertexCount;
    
    // Vertices
    var _vertices = _data[$ "vertices"];
    
    if (!is_struct(_vertices))
    {
        __BactaFail("This mesh has no vertices.");
    }
    
    var _names = struct_get_names(_vertices);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        var _attribute = _names[_i];
        var _info = _attributes[$ _attribute];
        var _entry = _vertices[$ _attribute];
        
        if (_info == undefined)
        {
            __BactaAlert($"This mesh's \"{_attribute}\" attribute isn't supported.");
        }
        else if (!is_struct(_entry) || !is_bool(_entry[$ "used"] ?? undefined))
        {
            __BactaFail($"This mesh's {_attribute} is damaged.");
        }
        else if (_entry.used)
        {
            _mesh.vertices[$ _attribute] = __BactaReadValues(_entry[$ "data"], _vertexCount * _info.width, $"The mesh's {_attribute}");
        }
        
        _i++;
    }
    
    if (!is_array(_mesh.vertices[$ "position"]))
    {
        __BactaFail("This mesh has no positions.");
    }
    
    // Indices
    var _indices = __BactaReadValues(_data[$ "indices"], -1, "This mesh's indices");
    
    _i = 0;
    repeat (array_length(_indices))
    {
        var _index = _indices[_i];
        
        if (_index < 0 || _index >= _vertexCount || _index != floor(_index))
        {
            __BactaFail($"Index {_i} points too big.");
        }
        
        _i++;
    }
    
    _mesh.indices = _indices;
    
    // Bone palette
    var _bones = __BactaReadValues(_data[$ "bones"], 8, "The mesh's bone palette");
    
    _i = 0;
    repeat (8)
    {
        if (_bones[_i] < 0 || _bones[_i] > 255 || _bones[_i] != floor(_bones[_i]))
        {
            _bones[_i] = 255;
        }
        
        _i++;
    }
    
    _mesh.bones = _bones;
    
    // Shapes
    var _shapes = _data[$ "shapes"] ?? [  ];
    
    if (!is_array(_shapes))
    {
        _shapes = [  ];
    }
    
    _i = 0;
    repeat (array_length(_shapes))
    {
        var _deltas = __BactaReadValues(_shapes[_i], -1, $"Shape {_i}");
        
        if (array_length(_deltas) != 0 && array_length(_deltas) != _vertexCount * 3)
        {
            __BactaFail($"Shape {_i} should have {_vertexCount * 3} values.");
        }
        
        array_push(_mesh.dynamicBuffers, _deltas);
        _i++;
    }
    
    return _mesh;
}