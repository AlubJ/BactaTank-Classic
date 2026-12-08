// Feather disable all

function GXRenderStateGetSrcColor(_state)
{
    var _value = __GXRenderStateGetString(_state, 0);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}