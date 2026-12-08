// Feather disable all

function __BactaMeshLegacyReadAttribute(_buffer, _mesh, _name)
{
    static _attributes = {
        Position:     { target: "position",     width: 3, codec: "f32" },
        Normal:       { target: "normal",       width: 4, codec: "snorm8" },
        Tangents:     { target: "tangent",      width: 4, codec: "snorm8" },
        ColourSet1:   { target: "color0",       width: 4, codec: "unorm8" },
        ColourSet2:   { target: "color1",       width: 4, codec: "unorm8" },
        UVSet1:       { target: "uv0",          width: 2, codec: "f32" },
        UVSet2:       { target: "uv1",          width: 2, codec: "f32" },
        BlendIndices: { target: "blendIndices", width: 4, codec: "u8" },
        BlendWeights: { target: "blendWeights", width: 4, codec: "unorm8" },
    };
    
    var _attribute = _attributes[$ _name];
    
    if (_attribute == undefined)
    {
        __BactaFail($"Unsupported mesh attribute \"{_name}\" in legacy bmesh.");
    }
    
    var _count = _mesh.vertexCount * _attribute.width;
    var _values = array_create(_count, 0);
    
    var _i = 0;
    repeat (_count)
    {
        _values[_i] = __BactaVertexRead(_buffer, _attribute.codec);
        _i++;
    }
    
    _mesh.vertices[$ _attribute.target] = _values;
}