// Feather disable all

function GXSamplerIsBuiltIn(_handle)
{
    return (__GXSamplerGetNumber(_handle, 8) == 1);
}