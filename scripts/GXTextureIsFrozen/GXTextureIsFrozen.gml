// Feather disable all

function GXTextureIsFrozen(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 6);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return (_value == 1);
}