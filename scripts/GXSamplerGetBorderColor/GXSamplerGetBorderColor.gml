// Feather disable all

function GXSamplerGetBorderColor(_handle)
{
    if (!GXSamplerExists(_handle))
    {
        __GXTrace("GXSamplerGetBorderColor: invalid sampler handle");
        return undefined;
    }

    return [__GXSamplerGetNumber(_handle, 4), __GXSamplerGetNumber(_handle, 5), __GXSamplerGetNumber(_handle, 6), __GXSamplerGetNumber(_handle, 7)];
}