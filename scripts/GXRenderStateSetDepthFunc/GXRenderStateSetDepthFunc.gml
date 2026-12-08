// Feather disable all

function GXRenderStateSetDepthFunc(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 6, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}