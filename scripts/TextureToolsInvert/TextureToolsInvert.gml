// Feather disable all

function TextureToolsInvert(_texture, _channels)
{
    if (!__TextureToolsInvert(_texture, _channels))
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return false;
    }

    return true;
}