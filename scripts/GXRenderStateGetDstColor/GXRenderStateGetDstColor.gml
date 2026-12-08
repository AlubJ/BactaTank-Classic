// Feather disable all

function GXRenderStateGetDstColor(_state)
{
    var _value = __GXRenderStateGetString(_state, 1);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}