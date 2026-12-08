// Feather disable all

function GXSamplerIsComparison(_handle)
{
    return (__GXSamplerGetNumber(_handle, 9) == 1);
}