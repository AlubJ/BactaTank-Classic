// Feather disable all

function GXSamplerGetMinLod(_handle)
{
    var _value = __GXSamplerGetNumber(_handle, 1);

    if (_value == -1 && !GXSamplerExists(_handle))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}