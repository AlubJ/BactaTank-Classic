// Feather disable all

/// v2 is data first. v3 / v4 are NU20 first.
/// @self BactaNU20
function __BactaNU20WriteContainer(_nu20, _data)
{
    var _nu20Size = buffer_get_size(_nu20);
    var _dataSize = buffer_get_size(_data);
    var _out = buffer_create(_nu20Size + 4 + _dataSize, buffer_fixed, 1);
    
    if (__file.version >= 3)
    {
        buffer_copy(_nu20, 0, _nu20Size, _out, 0);
        buffer_jump(_out, _nu20Size);
        buffer_write(_out, buffer_u32, _dataSize);
        buffer_copy(_data, 0, _dataSize, _out, _nu20Size + 4);
    }
    else
    {
        buffer_jump(_out, 0);
        buffer_write(_out, buffer_u32, _dataSize);
        buffer_copy(_data, 0, _dataSize, _out, 4);
        buffer_copy(_nu20, 0, _nu20Size, _out, _dataSize + 4);
    }
    
    buffer_jump(_out, 0);
    return _out;
}