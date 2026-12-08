// Feather disable all

function GXRenderStateGetSrcAlpha(_state)
{
    var _value = __GXRenderStateGetString(_state, 3);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}