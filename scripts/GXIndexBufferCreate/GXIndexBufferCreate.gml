// Feather disable all

function GXIndexBufferCreate(_buffer, _offset, _byteSize, _indexSize, _freeze = false, _name = "")
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXIndexBufferCreate: the buffer does not exist");
    }
    
    var _handle = __GXIndexBufferCreate(_buffer, buffer_get_size(_buffer), _offset, _byteSize, _indexSize, _freeze, _name);
    
    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _handle;
}
