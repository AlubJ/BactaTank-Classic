// Feather disable all

function GXVertexBufferGetBuffer(_handle)
{
    var _size = GXVertexBufferGetSize(_handle);

    if (_size < 0)
    {
        __GXTrace("GXVertexBufferGetBuffer: invalid vertex buffer handle");
        return -1;
    }

    var _buffer = buffer_create(_size, buffer_fixed, 1);

    if (!GXVertexBufferCopyBuffer(_handle, _buffer, 0))
    {
        buffer_delete(_buffer);
        return -1;
    }

    return _buffer;
}
