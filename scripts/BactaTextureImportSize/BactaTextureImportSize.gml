// Feather disable all

function BactaTextureImportSize(_width, _height, _cubemap)
{
    if (!_cubemap)
    {
        return [ BactaTextureNearestPowerOfTwo(_width), BactaTextureNearestPowerOfTwo(_height) ];
    }
    
    if (_width * 3 != _height * 4)
    {
        return undefined;
    }
    
    var _face = BactaTextureNearestPowerOfTwo(_width / 4);
    
    return [ _face * 4, _face * 3 ];
}