// Feather disable all

function GXRenderStateSetName(_state, _name)
{
    var _result = __GXRenderStateSetName(_state, _name);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}