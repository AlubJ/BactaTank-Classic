// Feather disable all

function GXRenderStateGetAlphaOp(_state)
{
    var _value = __GXRenderStateGetString(_state, 5);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}