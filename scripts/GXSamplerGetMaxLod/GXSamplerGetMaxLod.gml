// Feather disable all

function GXSamplerGetMaxLod(_handle)
{
    var _value = __GXSamplerGetNumber(_handle, 2);

    if (_value == -1 && !GXSamplerExists(_handle))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}