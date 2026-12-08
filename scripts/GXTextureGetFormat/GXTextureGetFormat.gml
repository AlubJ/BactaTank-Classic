// Feather disable all

function GXTextureGetFormat(_handle)
{
    var _value = __GXTextureGetString(_handle, 0);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}