// Feather disable all

function GXRenderStateSetWriteMask(_state, _value)
{
    var _result = __GXRenderStateSetNumber(_state, 1, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}