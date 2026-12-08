// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadBytes(_offset, _length)
{
    var _bytes = array_create(_length, 0);
    buffer_jump(__file.nu20Buffer, _offset);
    
    var _i = 0;
    repeat (_length)
    {
        _bytes[_i] = buffer_read(__file.nu20Buffer, buffer_u8);
        _i++;
    }
    
    buffer_jump(__file.nu20Buffer, 0);
    return _bytes;
}
