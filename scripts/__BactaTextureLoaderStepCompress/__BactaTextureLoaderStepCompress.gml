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
        
        if ((_width & (_width - 1)) != 0 || (_height & (_height - 1)) != 0)
        {
            __BactaFail($"Textures must be a power of two in size {_width} x {_height}.");
        }
        
        var _dds = TextureToolsGetDDS(__tt, TEXTURE_TOOLS_AUTO, TEXTURE_TOOLS_MIPS_MAX, false);
        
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