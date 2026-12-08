// Feather disable all

function TextureToolsSwizzle(_texture, _order)
{
    if (!__TextureToolsSwizzle(_texture, _order))
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return false;
    }

    return true;
}