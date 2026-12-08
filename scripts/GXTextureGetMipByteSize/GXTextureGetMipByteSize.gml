// Feather disable all

function GXTextureGetMipByteSize(_handle, _mip = 0)
{
    return __GXTextureGetMipSize(_handle, _mip, 3);
}