// Feather disable all

function GXRenderStateSetCull(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 7, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}