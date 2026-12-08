// Feather disable all

function GXRenderStateGetFill(_state)
{
    var _value = __GXRenderStateGetString(_state, 8);
    
    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _value;
}