// Feather disable all

function GXTextureGetName(_handle)
{
    var _value = __GXTextureGetString(_handle, 2);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}