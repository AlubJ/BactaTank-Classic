// Feather disable all

function __BactaMeshLegacyCounts(_buffer, _vertexCount, _triangleCount)
{
    if (_vertexCount <= 0 || _vertexCount > 0xFFFF)
    {
        __BactaFail($"This mesh has too many vertices: {_vertexCount} vertices.");
    }
    
    if (_triangleCount <= 0)
    {
        __BactaFail("This mesh has no triangles.");
    }
    
    if (_vertexCount * 12 > buffer_get_size(_buffer) - buffer_tell(_buffer))
    {
        __BactaFail("This file is too small.");
    }
}