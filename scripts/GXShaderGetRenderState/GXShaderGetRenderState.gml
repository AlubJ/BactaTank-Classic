// Feather disable all

function GXShaderGetRenderState(_shader)
{
    var _state = __GXShaderGetRenderState(_shader);
    
    if (_state < 0)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _state;
}