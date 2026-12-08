// Feather disable all

function GXRenderStateGetDepthBiasClamp(_state)
{
    var _value = __GXRenderStateGetNumber(_state, 7);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}