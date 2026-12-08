// Feather disable all

function GXRenderStateSetDepthClip(_state, _value)
{
    var _result = __GXRenderStateSetNumber(_state, 8, _value ? 1 : 0);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}