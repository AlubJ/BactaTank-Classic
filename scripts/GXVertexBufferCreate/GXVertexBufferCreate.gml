// Feather disable all

function GXVertexBufferCreate(_buffer, _offset, _byteSize, _vertexFormat, _slot, _freeze = false, _name = "")
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXVertexBufferCreate: the buffer does not exist");
    }
    
    var _handle = __GXVertexBufferCreate(_buffer, buffer_get_size(_buffer), _offset, _byteSize, _vertexFormat, _slot, _freeze, _name);
    
    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _handle;
}
