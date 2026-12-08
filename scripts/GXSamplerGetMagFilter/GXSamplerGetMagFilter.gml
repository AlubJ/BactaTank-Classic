// Feather disable all

function GXSamplerGetMagFilter(_handle)
{
    var _value = __GXSamplerGetString(_handle, 1);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}