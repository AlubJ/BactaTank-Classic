// Feather disable all

function GXTextureGetHeight(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 1);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}