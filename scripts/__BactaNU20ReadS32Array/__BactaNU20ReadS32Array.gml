// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadS32Array(_offset, _count)
{
    var _out = array_create(max(_count, 0), 0);
    
    if (_offset == 0 || _count <= 0)
    {
        return _out;
    }
    
    buffer_jump(__file.nu20Buffer, _offset);
    
    var _i = 0;
    repeat (_count)
    {
        _out[_i] = buffer_read(__file.nu20Buffer, buffer_s32);
        _i++;
    }
    
    buffer_jump(__file.nu20Buffer, 0);
    return _out;
}
