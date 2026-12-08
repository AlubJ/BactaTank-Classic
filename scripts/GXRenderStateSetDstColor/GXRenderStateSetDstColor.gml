// Feather disable all

function GXRenderStateSetDstColor(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 1, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}