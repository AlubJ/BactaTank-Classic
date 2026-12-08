// Feather disable all

/// @self BactaNU20
function __BactaNU20RegisterGeometry(_target)
{
    var _geometry = __RegisterFields("geometry", _target, __GetGeometrySize(), __GetGeometryFields());
    
    // Version 1 has no dynamic buffers
    if (!struct_exists(_geometry, "dynamicBufferCount"))
    {
        _geometry.dynamicBufferCount = 0;
        _geometry.dynamicBuffers = 0;
    }
    
    if (_geometry.dynamicBufferCount <= 0 || _geometry.dynamicBuffers == 0)
    {
        return;
    }
    
    var _targets = __ReadPointerArray(_geometry.dynamicBuffers, _geometry.dynamicBufferCount);
    __Register("dynamicBuffersArray", _geometry.dynamicBuffers, _geometry.dynamicBufferCount * 4, _targets);
    
    var _i = 0;
    repeat (_geometry.dynamicBufferCount)
    {
        var _dynamicBuffer = _targets[_i];
        
        if (_dynamicBuffer != undefined && _dynamicBuffer != 0 && !__IsGarbage(_dynamicBuffer))
        {
            __Register("dynamicBuffer", _dynamicBuffer, _geometry.vertexCount * 12, undefined);
        }
        
        _i++;
    }
}