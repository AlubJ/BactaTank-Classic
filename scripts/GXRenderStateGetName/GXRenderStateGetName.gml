// Feather disable all

function GXRenderStateGetName(_state)
{
    var _value = __GXRenderStateGetString(_state, 10);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}