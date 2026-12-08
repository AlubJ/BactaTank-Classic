// Feather disable all

function __BactaBufferWriteBuffer(_buffer, _source, _size)
{
    var _position = buffer_tell(_buffer);
    
    if (buffer_get_size(_buffer) < _position + _size)
    {
        buffer_resize(_buffer, max(_position + _size, buffer_get_size(_buffer) * 2));
    }
    
    buffer_copy(_source, 0, _size, _buffer, _position);
    buffer_seek(_buffer, buffer_seek_start, _position + _size);
}