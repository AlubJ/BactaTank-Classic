// Feather disable all

function GXRenderStateGetDepthFunc(_state)
{
    var _value = __GXRenderStateGetString(_state, 6);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}