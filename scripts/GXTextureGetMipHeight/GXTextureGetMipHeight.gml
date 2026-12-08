// Feather disable all

function GXTextureGetMipHeight(_handle, _mip = 0)
{
    return __GXTextureGetMipSize(_handle, _mip, 1);
}