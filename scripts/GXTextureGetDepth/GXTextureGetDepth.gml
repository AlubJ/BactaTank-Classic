// Feather disable all

function GXTextureGetDepth(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 2);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}