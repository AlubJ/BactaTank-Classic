// Feather disable all

function GXTextureIsCompressed(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 9);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return (_value == 1);
}