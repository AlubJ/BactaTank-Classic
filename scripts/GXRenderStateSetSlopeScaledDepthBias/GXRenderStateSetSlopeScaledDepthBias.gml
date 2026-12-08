// Feather disable all

function GXRenderStateSetSlopeScaledDepthBias(_state, _value)
{
    var _result = __GXRenderStateSetNumber(_state, 6, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}