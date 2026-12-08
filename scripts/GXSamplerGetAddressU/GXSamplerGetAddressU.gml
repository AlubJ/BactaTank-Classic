// Feather disable all

function GXSamplerGetAddressU(_handle)
{
    var _value = __GXSamplerGetString(_handle, 3);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}