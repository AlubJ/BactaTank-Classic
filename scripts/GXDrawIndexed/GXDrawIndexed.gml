// Feather disable all

function GXDrawIndexed(_shader, _format, _vertexBuffers, _indexBuffer, _topology = GX_PRIMITIVE_TRIANGLE_STRIP, _firstIndex = 0, _indexCount = -1, _baseVertex = 0, _instanceCount = 1, _firstInstance = 0)
{
    if (!__GXBatchActive())
    {
        draw_flush();
    }
    
    var _result = __GXDrawIndexed(_shader, _format, _vertexBuffers, _indexBuffer, _topology, _firstIndex, _indexCount, _baseVertex, _instanceCount, _firstInstance);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}