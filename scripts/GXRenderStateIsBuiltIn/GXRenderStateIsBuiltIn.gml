// Feather disable all

function GXRenderStateIsBuiltIn(_state)
{
    return (__GXRenderStateGetNumber(_state, 13) == 1);
}