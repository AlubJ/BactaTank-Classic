// Feather disable all

function GXRenderStateSetFill(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 8, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}