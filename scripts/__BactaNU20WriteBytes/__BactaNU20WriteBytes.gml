// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20WriteBytes(_offset, _bytes)
{
    buffer_jump(__write.buffer, _offset);
    
    var _i = 0;
    repeat (array_length(_bytes))
    {
        buffer_write(__write.buffer, buffer_u8, _bytes[_i]);
        _i++;
    }
    
    buffer_jump(__write.buffer, 0);
}
