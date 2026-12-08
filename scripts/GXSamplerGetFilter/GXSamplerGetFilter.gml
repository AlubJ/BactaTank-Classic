// Feather disable all

function GXSamplerGetFilter(_handle)
{
    if (!GXSamplerExists(_handle))
    {
        __GXTrace("GXSamplerGetFilter: invalid sampler handle");
        return undefined;
    }

    if (__GXSamplerGetNumber(_handle, 0) > 1)
    {
        return "anisotropic";
    }

    var _min = __GXSamplerGetString(_handle, 0);
    var _mag = __GXSamplerGetString(_handle, 1);
    var _mip = __GXSamplerGetString(_handle, 2);

    return ((_min == _mag) && (_mag == _mip)) ? _min : "mixed";
}