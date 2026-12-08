// Feather disable all

function GXIndexBufferCopyBuffer(_handle, _buffer, _dstOffset = 0)
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXIndexBufferCopyBuffer: the buffer does not exist");
    }

    var _result = __GXIndexBufferCopy(_handle, _buffer, buffer_get_size(_buffer), _dstOffset);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}
