// Feather disable all

function __BactaIndexEncode(_indices)
{
    var _count = array_length(_indices);
    var _buffer = buffer_create(max(_count * 2, 1), buffer_fixed, 1);
    
    var _i = 0;
    repeat (_count)
    {
        buffer_write(_buffer, buffer_u16, _indices[_i]);
        _i++;
    }
    
    buffer_jump(_buffer, 0);
    return _buffer;
}