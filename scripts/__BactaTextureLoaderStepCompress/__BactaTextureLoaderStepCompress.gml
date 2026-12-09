// Feather disable all

function __BactaTextureLoaderStepCompress()
{
    if (!__isPNG)
    {
        return true;
    }
    
    try
    {
        __tt = TextureToolsCreate();
        
        if (__tt == -1)
        {
            __BactaFail("Couldn't start the texture compressor.");
        }
        
        if (!TextureToolsLoad(__tt, __textureBuffer))
        {
            __BactaFail($"Couldn't decode {filename_name(__path)}.");
        }
        
        var _width = TextureToolsGetWidth(__tt);
        var _height = TextureToolsGetHeight(__tt);
        var _size = BactaTextureImportSize(_width, _height, __options.cubemap);
        
        if (_size == undefined)
        {
            __BactaFail($"Cubemaps must be a crossed image 4 faces wide and 3 faces high. {filename_name(__path)} is {_width} x {_height}.");
        }
        
        if (_size[0] != _width || _size[1] != _height)
        {
            if (!TextureToolsResize(__tt, _size[0], _size[1], TEXTURE_TOOLS_FILTER_CUBIC))
            {
                __BactaFail($"Couldn't resize {filename_name(__path)} to {_size[0]} x {_size[1]}.");
            }
        }
        
        var _mips = __options.mipmaps ? TEXTURE_TOOLS_MIPS_MAX : TEXTURE_TOOLS_MIPS_NONE;
        var _dds = TextureToolsGetDDS(__tt, __options.format, _mips, __options.cubemap);
        
        if (_dds == -1)
        {
            __BactaFail($"Couldn't compress {filename_name(__path)}.");
        }
        
        buffer_delete(__textureBuffer);
        __textureBuffer = _dds;
        
        TextureToolsDestroy(__tt);
        __tt = -1;
        
        return true;
    }
    catch (_e)
    {
        __error = _e.message;
        return false;
    }
}