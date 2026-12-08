// Feather disable all

function GXRenderStateSetDepthTest(_state, _value)
{
    var _result = __GXRenderStateSetNumber(_state, 3, _value ? 1 : 0);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}