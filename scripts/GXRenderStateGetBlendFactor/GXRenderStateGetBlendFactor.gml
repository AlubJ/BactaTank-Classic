// Feather disable all

function GXRenderStateGetBlendFactor(_state)
{
    var _red = __GXRenderStateGetNumber(_state, 9);

    if (is_undefined(_red))
    {
        __GXTrace(__GXGetLastError());
        return undefined;
    }

    return [_red, __GXRenderStateGetNumber(_state, 10), __GXRenderStateGetNumber(_state, 11), __GXRenderStateGetNumber(_state, 12)];
}