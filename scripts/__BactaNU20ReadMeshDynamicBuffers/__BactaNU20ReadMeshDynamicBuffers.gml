// Feather disable all

/// @self BactaNU20
function __BactaNU20ReadMeshDynamicBuffers(_geometry)
{
    var _out = [  ];
    
    if (_geometry.dynamicBufferCount <= 0 || _geometry.dynamicBuffers == 0)
    {
        return _out;
    }
    
    var _targets = __GetObject(_geometry.dynamicBuffers) ?? [  ];
    var _floatCount = _geometry.vertexCount * 3;
    
    var _i = 0;
    repeat (array_length(_targets))
    {
        var _target = _targets[_i];
        var _values = [  ];
        
        if (_target != undefined && _target != 0 && !__IsGarbage(_target))
        {
            _values = array_create(_floatCount, 0);
            buffer_jump(__file.nu20Buffer, _target);
            
            var _j = 0;
            repeat (_floatCount)
            {
                _values[_j] = buffer_read(__file.nu20Buffer, buffer_f32);
                _j++;
            }
            
            buffer_jump(__file.nu20Buffer, 0);
        }
        
        array_push(_out, _values);
        
        _i++;
    }
    
    return _out;
}