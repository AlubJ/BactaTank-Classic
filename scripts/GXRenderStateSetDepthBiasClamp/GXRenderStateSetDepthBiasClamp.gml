// Feather disable all

function GXRenderStateSetDepthBiasClamp(_state, _value)
{
    var _result = __GXRenderStateSetNumber(_state, 7, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}