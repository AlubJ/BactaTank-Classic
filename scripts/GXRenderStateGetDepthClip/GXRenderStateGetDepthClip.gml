// Feather disable all

function GXRenderStateGetDepthClip(_state)
{
    var _value = __GXRenderStateGetNumber(_state, 8);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
        return undefined;
    }

    return (_value == 1);
}