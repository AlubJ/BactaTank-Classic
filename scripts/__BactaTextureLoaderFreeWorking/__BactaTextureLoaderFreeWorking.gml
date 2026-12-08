// Feather disable all

/// @self BactaTextureLoader
function __BactaTextureLoaderFreeWorking()
{
    if (__textureBuffer != undefined && buffer_exists(__textureBuffer))
    {
        buffer_delete(__textureBuffer);
    }
    
    __textureBuffer = undefined;
    
    if (__tt != -1)
    {
        TextureToolsDestroy(__tt);
        __tt = -1;
    }
}