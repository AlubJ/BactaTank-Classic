// Feather disable all

function GXSamplerGetAddressV(_handle)
{
    var _value = __GXSamplerGetString(_handle, 4);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}