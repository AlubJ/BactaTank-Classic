// Feather disable all

function GXRenderStateGetDepthWrite(_state)
{
    var _value = __GXRenderStateGetNumber(_state, 4);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
        return undefined;
    }

    return (_value == 1);
}