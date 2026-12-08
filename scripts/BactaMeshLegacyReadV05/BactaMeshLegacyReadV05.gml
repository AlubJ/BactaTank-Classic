// Feather disable all

function __BactaMeshLegacyReadV05(_buffer, _boneCount)
{
    var _mesh = new BactaMesh();
    
    buffer_read(_buffer, buffer_string);
    repeat (buffer_read(_buffer, buffer_s32))
    {
        buffer_read(_buffer, buffer_string);
    }
    
    buffer_read(_buffer, buffer_string); // Mesh
    
    var _vertexCount = buffer_read(_buffer, buffer_u32);
    var _triangleCount = buffer_read(_buffer, buffer_u32);
    
    __BactaMeshLegacyCounts(_buffer, _vertexCount, _triangleCount);
    
    _mesh.vertexCount = _vertexCount;
    _mesh.primitiveType = 6;
    _mesh.bones = __BactaMeshLegacyPalette(_buffer, _boneCount);
    
    buffer_read(_buffer, buffer_string);
    var _attributeCount = buffer_read(_buffer, buffer_u32);
    
    repeat (_attributeCount)
    {
        buffer_read(_buffer, buffer_string);
    }
    
    buffer_read(_buffer, buffer_string); // Vertices
    
    repeat (_attributeCount)
    {
        __BactaMeshLegacyReadAttribute(_buffer, _mesh, buffer_read(_buffer, buffer_string));
    }
    
    buffer_read(_buffer, buffer_string); // Triangles
    
    _mesh.indices = array_create(_triangleCount + 2, 0);
    
    var _i = 0;
    repeat (_triangleCount + 2)
    {
        _mesh.indices[_i] = buffer_read(_buffer, buffer_u16);
        _i++;
    }
    
    buffer_read(_buffer, buffer_string);
    var _shapeCount = buffer_read(_buffer, buffer_u32);
    
    repeat (_shapeCount)
    {
        var _values = array_create(_vertexCount * 3, 0);
        var _any = false;
        
        var _v = 0;
        repeat (_vertexCount)
        {
            var _x = buffer_read(_buffer, buffer_f32);
            var _y = buffer_read(_buffer, buffer_f32);
            var _z = buffer_read(_buffer, buffer_f32);
            var _base = _v * 3;
            
            _values[_base] = _x;
            _values[_base + 1] = _z;
            _values[_base + 2] = -_y;
            
            _any = _any || (abs(_x) > 0.0001) || (abs(_y) > 0.0001) || (abs(_z) > 0.0001);
            _v++;
        }
        
        array_push(_mesh.dynamicBuffers, _any ? _values : [  ]);
    }
    
    return _mesh;
}