// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20CopyDataRange(_list, _index, _start, _size)
{
    if (_size <= 0)
    {
        return undefined;
    }
    
    if (_index < 0 || _index >= array_length(_list))
    {
        __BactaAlert($"Data buffer index {_index} is out of range.");
        return undefined;
    }
    
    var _source = _list[_index];
    
    if (_start < 0 || _start + _size > _source.size)
    {
        __BactaAlert($"Range {_start} + {_size} is outside data buffer {_index} of {_source.size} bytes.");
        return undefined;
    }
    
    var _buffer = buffer_create(_size, buffer_fixed, 1);
    buffer_copy(__buffer, _source.offset + _start, _size, _buffer, 0);
    
    return _buffer;
}
