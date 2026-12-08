// Feather disable all

function GXRenderStateDestroy(_state)
{
    var _result = __GXRenderStateDestroy(_state);
    
    if (!_result && GXRenderStateExists(_state))
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}
