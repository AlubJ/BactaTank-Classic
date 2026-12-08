// Feather disable all

function BactaMeshSerialize(_mesh)
{
    static _attributes = __BactaVertexAttributes();
    static _order = [ "position", "normal", "tangent", "binormal", "color0", "color1", "uv0", "uv1", "uv2", "uv3", "blendWeights", "blendIndices", "extra0", "extra1" ];
    
    var _vertices = {  };
    
    var _i = 0;
    repeat (array_length(_order))
    {
        var _name = _order[_i];
        var _data = _mesh.vertices[$ _name];
        var _used = is_array(_data) && array_length(_data) > 0;
        
        _vertices[$ _name] = {
            used: _used,
            data: _used ? variable_clone(_data) : [  ],
        };
        
        _i++;
    }
    
    var _shapes = [  ];
    
    _i = 0;
    repeat (array_length(_mesh.dynamicBuffers))
    {
        array_push(_shapes, variable_clone(_mesh.dynamicBuffers[_i]));
        _i++;
    }
    
    return {
        name: _mesh.name,
        primitiveType: _mesh.primitiveType,
        vertexCount: _mesh.vertexCount,
        indexCount: array_length(_mesh.indices),
        vertices: _vertices,
        indices: variable_clone(_mesh.indices),
        bones: variable_clone(_mesh.bones),
        shapes: _shapes,
    };
}