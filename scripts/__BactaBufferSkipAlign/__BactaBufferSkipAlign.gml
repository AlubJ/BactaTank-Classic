// Feather disable all

function __BactaBufferSkipAlign(_buffer, _alignment)
{
    var _position = buffer_tell(_buffer);
    buffer_seek(_buffer, buffer_seek_start, _position + (_alignment - (_position mod _alignment)) mod _alignment);
}