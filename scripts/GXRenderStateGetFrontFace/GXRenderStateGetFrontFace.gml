// Feather disable all

function GXRenderStateGetFrontFace(_state)
{
    var _value = __GXRenderStateGetString(_state, 9);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}