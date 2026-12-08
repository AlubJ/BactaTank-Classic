// Feather disable all

function TextureToolsCreate()
{
    var _texture = __TextureToolsCreate();
    
    if (_texture <= 0)
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return -1;
    }

    return _texture;
}