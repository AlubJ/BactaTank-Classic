// Feather disable all

function GXSamplerGetMinFilter(_handle)
{
    var _value = __GXSamplerGetString(_handle, 0);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}