// Feather disable all

function GXSamplerGetLodBias(_handle)
{
    var _value = __GXSamplerGetNumber(_handle, 3);

    if (_value == -1 && !GXSamplerExists(_handle))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}