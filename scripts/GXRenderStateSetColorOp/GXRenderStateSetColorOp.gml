// Feather disable all

function GXRenderStateSetColorOp(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 2, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}