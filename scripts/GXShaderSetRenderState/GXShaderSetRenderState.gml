// Feather disable all

function GXShaderSetRenderState(_shader, _state)
{
    var _result = __GXShaderSetRenderState(_shader, _state);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}