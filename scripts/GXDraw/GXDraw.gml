// Feather disable all

function GXDraw(_shader, _format, _vertexBuffers, _topology = GX_PRIMITIVE_TRIANGLE_STRIP, _firstVertex = 0, _vertexCount = -1, _instanceCount = 1, _firstInstance = 0)
{
    if (!__GXBatchActive())
    {
        draw_flush();
    }
    
    var _result = __GXDraw(_shader, _format, _vertexBuffers, _topology, _firstVertex, _vertexCount, _instanceCount, _firstInstance);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}
