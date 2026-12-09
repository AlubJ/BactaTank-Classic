// Feather disable all

function BactaTextureImportOptions(_format = TEXTURE_TOOLS_AUTO, _cubemap = false, _mipmaps = true) constructor
{
    format = _format;
    cubemap = _cubemap;
    mipmaps = _mipmaps;
    
    static FromTexture = function (_texture)
    {
        switch (__BactaTextureGetFourCC(_texture))
        {
            case "DXT1":
                format = TEXTURE_TOOLS_DXT1;
                break;
            case "DXT3":
                format = TEXTURE_TOOLS_DXT3;
                break;
            case "DXT5":
                format = TEXTURE_TOOLS_DXT5;
                break;
            default:
                format = TEXTURE_TOOLS_AUTO;
                break;
        }
        
        cubemap = _texture.cubemap;
        mipmaps = (_texture.mipCount > 1);
        
        return self;
    }
}