// Feather disable all

function TextureToolsGetDDS(_texture, _format = TEXTURE_TOOLS_AUTO, _mipLevels = TEXTURE_TOOLS_MIPS_NONE, _cubemapFromCrossedImage = false)
{
    var _size = __TextureToolsEncodeDDS(_texture, _format, _mipLevels, _cubemapFromCrossedImage);
    
    if (_size < 0)
    {
        __TextureToolsWarn(__TextureToolsGetLastError());
        return -1;
    }

    return __TextureToolsMakeBuffer(_texture, _size);
}