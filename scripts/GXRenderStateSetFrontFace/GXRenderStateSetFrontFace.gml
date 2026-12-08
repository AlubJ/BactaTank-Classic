// Feather disable all

function GXRenderStateSetFrontFace(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 9, _value);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}