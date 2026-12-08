// Feather disable all

function __BactaTextureLoaderStepBuild()
{
    try
    {
        var _info = __BactaTextureDDSInfo(__textureBuffer);
        
        __texture = new BactaTexture();
        __texture.data = __textureBuffer;
        __texture.width = _info.width;
        __texture.height = _info.height;
        __texture.mipCount = _info.mipCount;
        __texture.cubemap = _info.cubemap;
        
        __textureBuffer = undefined;
        
        return true;
    }
    catch (_e)
    {
        __error = _e.message;
        return false;
    }
}