// Feather disable all

function GXSamplerGetName(_handle)
{
    var _value = __GXSamplerGetString(_handle, 7);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}