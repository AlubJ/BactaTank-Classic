// Feather disable all

function __TextureToolsMakeBuffer(_texture, _size)
{
    var _buffer = buffer_create(_size, buffer_fixed, 1);
    if (!__TextureToolsTakeOutput(_texture, buffer_get_address(_buffer), _size))
    {
        buffer_delete(_buffer);
        __TextureToolsWarn(__TextureToolsGetLastError());
        return -1;
    }
    
    buffer_set_used_size(_buffer, _size);

    return _buffer;
}
