// Feather disable all

function GXRenderStateSetSrcAlpha(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 3, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}