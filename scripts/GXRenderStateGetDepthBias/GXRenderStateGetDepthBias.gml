// Feather disable all

function GXRenderStateGetDepthBias(_state)
{
    var _value = __GXRenderStateGetNumber(_state, 5);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}