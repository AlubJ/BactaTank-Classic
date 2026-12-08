// Feather disable all

function TextureToolsGetPNG(_texture)
{
    var _size = __TextureToolsEncodePNG(_texture);
    
    if (_size < 0)
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return -1;
    }

    return __TextureToolsMakeBuffer(_texture, _size);
}