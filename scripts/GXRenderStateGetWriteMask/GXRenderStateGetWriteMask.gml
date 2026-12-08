// Feather disable all

function GXRenderStateGetWriteMask(_state)
{
    var _value = __GXRenderStateGetNumber(_state, 1);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}