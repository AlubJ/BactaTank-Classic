// Feather disable all

function GXTextureGetDataSize(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 7);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}