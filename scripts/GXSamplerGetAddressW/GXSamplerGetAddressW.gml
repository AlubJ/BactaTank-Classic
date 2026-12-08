// Feather disable all

function GXSamplerGetAddressW(_handle)
{
    var _value = __GXSamplerGetString(_handle, 5);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}