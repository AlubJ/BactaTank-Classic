// Feather disable all

function GXRenderStateSetDepthBias(_state, _value)
{
    var _result = __GXRenderStateSetNumber(_state, 5, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}