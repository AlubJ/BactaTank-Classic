// Feather disable all

function GXVertexBufferUpdate(_handle, _buffer, _offset, _byteSize, _dstOffset = 0)
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXVertexBufferUpdate: the buffer does not exist");
    }
    
    var _result = __GXVertexBufferUpdate(_handle, _buffer, buffer_get_size(_buffer), _offset, _byteSize, _dstOffset);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}