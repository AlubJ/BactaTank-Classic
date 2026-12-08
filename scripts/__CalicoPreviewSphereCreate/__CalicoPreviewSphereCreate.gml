// Feather disable all

function __CalicoPreviewSphereCreate(_segments, _rings)
{
    var _vertexCount = (_segments + 1) * (_rings + 1);
    var _position = array_create(_vertexCount * 3, 0);
    var _normal = array_create(_vertexCount * 4, 0);
    var _tangent = array_create(_vertexCount * 4, 0);
    var _binormal = array_create(_vertexCount * 4, 0);
    var _uv = array_create(_vertexCount * 2, 0);
    
    var _v = 0;
    var _r = 0;
    repeat (_rings + 1)
    {
        var _phi = 180 * _r / _rings;
        var _sinPhi = dsin(_phi);
        var _cosPhi = dcos(_phi);
        
        var _s = 0;
        repeat (_segments + 1)
        {
            var _theta = 360 * _s / _segments;
            var _sinTheta = dsin(_theta);
            var _cosTheta = dcos(_theta);
            
            var _x = _sinPhi * _cosTheta;
            var _y = _cosPhi;
            var _z = _sinPhi * _sinTheta;
            
            _position[_v * 3] = _x;
            _position[_v * 3 + 1] = _y;
            _position[_v * 3 + 2] = _z;
            
            _normal[_v * 4] = _x;
            _normal[_v * 4 + 1] = _y;
            _normal[_v * 4 + 2] = _z;
            
            _tangent[_v * 4] = _sinTheta;
            _tangent[_v * 4 + 2] = -_cosTheta;
            _tangent[_v * 4 + 3] = 1;
            
            _binormal[_v * 4] = _cosPhi * _cosTheta;
            _binormal[_v * 4 + 1] = -_sinPhi;
            _binormal[_v * 4 + 2] = _cosPhi * _sinTheta;
            
            _uv[_v * 2] = (_s / _segments) * 4;
            _uv[_v * 2 + 1] = (_r / _rings) * 2;
            
            _v++;
            _s++;
        }
        
        _r++;
    }
    
    var _indices = array_create(_segments * _rings * 6, 0);
    var _i = 0;
    
    _r = 0;
    repeat (_rings)
    {
        var _s = 0;
        repeat (_segments)
        {
            var _a = _r * (_segments + 1) + _s;
            var _b = _a + _segments + 1;
            
            _indices[_i] = _a;
            _indices[_i + 1] = _a + 1;
            _indices[_i + 2] = _b;
            _indices[_i + 3] = _a + 1;
            _indices[_i + 4] = _b + 1;
            _indices[_i + 5] = _b;
            
            _i += 6;
            _s++;
        }
        
        _r++;
    }
    
    var _sphere = {  };
    
    var _buffer = __CalicoPreviewVertexBuffer({
        vertexCount: _vertexCount,
        vertices: {
            position: _position,
            normal: _normal,
            tangent: _tangent,
            binormal: _binormal,
            uv0: _uv,
        },
    });
    
    _sphere.vertexBuffer = CalicoVertexBufferCreate(_sphere, _buffer, 0, buffer_get_size(_buffer), undefined, "CalicoPreviewSphere");
    buffer_delete(_buffer);
    
    _sphere.indexBuffer = CalicoIndexBufferCreateFromArray(_sphere, _indices, "CalicoPreviewSphere");
    
    return _sphere;
}