// Feather disable all

function TextureToolsDestroy(_texture)
{
    if (!__TextureToolsDestroy(_texture))
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return false;
    }

    return true;
}