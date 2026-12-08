// Feather disable all

function GXRenderStateGetSlopeScaledDepthBias(_state)
{
    var _value = __GXRenderStateGetNumber(_state, 6);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}