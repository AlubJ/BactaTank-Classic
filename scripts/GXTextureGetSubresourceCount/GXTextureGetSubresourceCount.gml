// Feather disable all

function GXTextureGetSubresourceCount(_handle)
{
    var _value = __GXTextureGetNumber(_handle, 8);

    if (_value < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}