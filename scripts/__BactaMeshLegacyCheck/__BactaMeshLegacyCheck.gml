// Feather disable all

function __BactaMeshLegacyCheck(_mesh)
{
    if (!is_array(_mesh.vertices[$ "position"]))
    {
        __BactaFail("This mesh has no positions.");
    }
    
    var _i = 0;
    repeat (array_length(_mesh.indices))
    {
        if (_mesh.indices[_i] >= _mesh.vertexCount)
        {
            __BactaFail($"Index {_i} points too big.");
        }
        
        _i++;
    }
}