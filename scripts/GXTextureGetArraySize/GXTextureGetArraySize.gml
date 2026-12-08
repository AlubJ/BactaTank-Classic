// Feather disable all

function GXTextureGetArraySize(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 4);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}