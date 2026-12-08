// Feather disable all

function TextureToolsGetRaw(_texture)
{
    var _size = __TextureToolsEncodeRaw(_texture);
    
    if (_size < 0)
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return -1;
    }

    return __TextureToolsMakeBuffer(_texture, _size);
}