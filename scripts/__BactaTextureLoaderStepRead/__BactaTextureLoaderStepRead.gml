// Feather disable all

function __BactaTextureLoaderStepRead()
{
    try
    {
        __textureBuffer = buffer_load(__path);
        
        if (__textureBuffer == -1)
        {
            __textureBuffer = undefined;
            __BactaFail($"Couldn't read {filename_name(__path)}.");
        }
        
        var _magic = buffer_read_chars(__textureBuffer, 4);
        buffer_jump(__textureBuffer, 0);
        
        if (_magic == "DDS ")
        {
            var _info = __BactaTextureDDSInfo(__textureBuffer);
            
            if (!__BactaTextureDDSValidate(_info.fourCC))
            {
                __BactaFail($"DDS format \"{_info.fourCC}\" isn't supported, use DXT1, DXT3 or DXT5.");
            }
            
            if ((_info.width mod 4) != 0 || (_info.height mod 4) != 0)
            {
                __BactaFail($"DDS textures must be a multiple of 4 in size {_info.width} x {_info.height}.");
            }
        }
        else if (string_copy(_magic, 2, 3) == "PNG")
        {
            __isPNG = true;
        }
        else
        {
            __BactaFail($"{filename_name(__path)} isn't a PNG or DDS file.");
        }
        
        return true;
    }
    catch (_e)
    {
        __error = _e.message;
        return false;
    }
}