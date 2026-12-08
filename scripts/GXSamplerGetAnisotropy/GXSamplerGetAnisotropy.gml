// Feather disable all

function GXSamplerGetAnisotropy(_handle)
{
    var _value = __GXSamplerGetNumber(_handle, 0);

    if (_value == -1 && !GXSamplerExists(_handle))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}