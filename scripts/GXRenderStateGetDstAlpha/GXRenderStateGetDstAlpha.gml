// Feather disable all

function GXRenderStateGetDstAlpha(_state)
{
    var _value = __GXRenderStateGetString(_state, 4);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}