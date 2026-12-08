// Feather disable all

function GXRenderStateGetCull(_state)
{
    var _value = __GXRenderStateGetString(_state, 7);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}