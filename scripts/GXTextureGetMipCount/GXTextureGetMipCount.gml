// Feather disable all

function GXTextureGetMipCount(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 3);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}