// Feather disable all

function GXRenderStateSetDstAlpha(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 4, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}