// Feather disable all

function GXSamplerGetMipFilter(_handle)
{
    var _value = __GXSamplerGetString(_handle, 2);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}