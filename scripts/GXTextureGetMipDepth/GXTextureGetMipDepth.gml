// Feather disable all

function GXTextureGetMipDepth(_handle, _mip = 0)
{
    return __GXTextureGetMipSize(_handle, _mip, 2);
}