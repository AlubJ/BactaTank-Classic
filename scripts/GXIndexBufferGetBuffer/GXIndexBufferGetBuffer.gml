// Feather disable all

function GXIndexBufferGetBuffer(_handle)
{
    var _size = GXIndexBufferGetSize(_handle);

    if (_size < 0)
    {
        __GXTrace("GXIndexBufferGetBuffer: invalid index buffer handle");
        return -1;
    }

    var _buffer = buffer_create(_size, buffer_fixed, 1);

    if (!GXIndexBufferCopyBuffer(_handle, _buffer, 0))
    {
        buffer_delete(_buffer);
        return -1;
    }

    return _buffer;
}
