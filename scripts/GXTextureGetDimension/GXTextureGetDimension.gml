// Feather disable all

function GXTextureGetDimension(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 10);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}