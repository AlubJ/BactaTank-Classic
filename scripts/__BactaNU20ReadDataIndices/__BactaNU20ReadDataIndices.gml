// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadDataIndices(_list, _index, _start, _count)
{
    if (_count <= 0)
    {
        return [  ];
    }
    
    if (_index < 0 || _index >= array_length(_list))
    {
        __BactaFail($"Index buffer {_index} is out of range.");
        return [  ];
    }
    
    var _source = _list[_index];
    
    if (_start < 0 || (_start + _count) * 2 > _source.size)
    {
        __BactaFail($"Indices {_start} + {_count} are outside index buffer {_index} of {_source.size} bytes.");
        return [  ];
    }
    
    var _out = array_create(_count, 0);
    buffer_jump(__buffer, _source.offset + _start * 2);
    
    var _i = 0;
    repeat (_count)
    {
        _out[_i] = buffer_read(__buffer, buffer_u16);
        _i++;
    }
    
    buffer_jump(__buffer, 0);
    return _out;
}
