// Feather disable all

function GXRenderStateSetSrcColor(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 0, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}