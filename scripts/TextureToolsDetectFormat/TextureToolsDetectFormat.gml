// Feather disable all

function TextureToolsDetectFormat(_texture)
{
    var _format = __TextureToolsDetectFormat(_texture);
    
    if (_format < 0)
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return -1;
    }

    return _format;
}