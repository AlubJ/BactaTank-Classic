// Feather disable all

function __BactaMeshLegacyReadV03(_buffer, _boneCount)
{
    static _order = [ "Position", "Normal", "ColourSet1", "UVSet1", "BlendIndices", "BlendWeights" ];
    
    var _mesh = new BactaMesh();
    
    buffer_read(_buffer, buffer_string); // Materials
    buffer_read(_buffer, buffer_u32);
    buffer_read(_buffer, buffer_string); // Bones
    buffer_read(_buffer, buffer_u32);
    buffer_read(_buffer, buffer_string); // Meshes
    buffer_read(_buffer, buffer_u32);
    buffer_read(_buffer, buffer_string); // MeshData
    
    var _triangleCount = buffer_read(_buffer, buffer_u32);
    var _vertexCount = buffer_read(_buffer, buffer_u32);
    
    __BactaMeshLegacyCounts(_buffer, _vertexCount, _triangleCount);
    
    _mesh.vertexCount = _vertexCount;
    _mesh.primitiveType = 6;
    _mesh.bones = __BactaMeshLegacyPalette(_buffer, _boneCount);
    
    buffer_read(_buffer, buffer_string); // MeshAttributes
    var _attributeCount = buffer_read(_buffer, buffer_u32);
    
    repeat (_attributeCount)
    {
        buffer_read(_buffer, buffer_string);
    }
    
    buffer_read(_buffer, buffer_string); // VertexBuffer
    
    var _blocks = (_attributeCount > 4) ? 6 : 4;
    
    var _i = 0;
    repeat (_blocks)
    {
        buffer_read(_buffer, buffer_string);
        __BactaMeshLegacyReadAttribute(_buffer, _mesh, _order[_i]);
        _i++;
    }
    
    buffer_read(_buffer, buffer_string); // IndexBuffer
    buffer_read(_buffer, buffer_u32);
    
    _mesh.indices = array_create(_triangleCount + 2, 0);
    
    _i = 0;
    repeat (_triangleCount + 2)
    {
        _mesh.indices[_i] = buffer_read(_buffer, buffer_s16) & 0xFFFF;
        _i++;
    }
    
    return _mesh;
}