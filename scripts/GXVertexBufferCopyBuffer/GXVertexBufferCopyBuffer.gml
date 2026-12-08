// Feather disable all

function GXVertexBufferCopyBuffer(_handle, _buffer, _dstOffset = 0)
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXVertexBufferCopyBuffer: the buffer does not exist");
    }

    var _result = __GXVertexBufferCopy(_handle, _buffer, buffer_get_size(_buffer), _dstOffset);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}
