// Feather disable all

function GXTextureGetInfo(_handle)
{
    var _info = __GXTextureGetInfo(_handle);

    if (is_undefined(_info))
    {
        __GXTrace(__GXGetLastError());
    }

    return _info;
}