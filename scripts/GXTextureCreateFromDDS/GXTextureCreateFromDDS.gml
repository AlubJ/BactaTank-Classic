// Feather disable all

function GXTextureCreateFromDDS(_buffer, _offset = 0, _byteSize = -1, _freeze = false, _name = "")
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXTextureCreateFromDDS: the buffer does not exist");
    }

    var _bufferSize = buffer_get_size(_buffer);

    if (_byteSize < 0)
    {
        _byteSize = _bufferSize - _offset;
    }

    var _handle = __GXTextureCreateFromDDS(_buffer, _bufferSize, _offset, _byteSize, _freeze, _name);

    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _handle;
}