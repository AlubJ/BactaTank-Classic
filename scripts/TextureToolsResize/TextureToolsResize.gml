// Feather disable all

function TextureToolsResize(_texture, _width, _height, _filter = TEXTURE_TOOLS_FILTER_LINEAR)
{
    if (!__TextureToolsResize(_texture, _width, _height, _filter))
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return false;
    }

    return true;
}