// Feather disable all

function __BactaNU20ToModelMeshes(_model)
{
    var _lookup = {  };
    
    var _i = 0;
    repeat (array_length(__data.meshes))
    {
        var _source = __data.meshes[_i];
        var _mesh = new BactaMesh();
        
        __CopyFields(_mesh, _source.geometry, _system.__nu20GeometryFields);
        
        _mesh.vertexCount = _source.geometry.vertexCount;
        _mesh.indices = _source.indices;
        _mesh.dynamicBuffers = _source.dynamicBuffers;
        
        _lookup[$ string(_source.offset)] = _i;
        array_push(_model.__meshes, _mesh);
        
        _i++;
    }
    
    __data.meshLookup = _lookup;
}