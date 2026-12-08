// Feather disable all

function GXSamplerGetComparison(_handle)
{
    var _value = __GXSamplerGetString(_handle, 6);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}