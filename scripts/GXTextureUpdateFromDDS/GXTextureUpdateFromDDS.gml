// Feather disable all

function GXTextureUpdateFromDDS(_texture, _buffer, _offset = 0, _byteSize = -1)
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXTextureUpdateFromDDS: the buffer does not exist");
    }

    var _bufferSize = buffer_get_size(_buffer);

    if (_byteSize < 0)
    {
        _byteSize = _bufferSize - _offset;
    }

    var _result = __GXTextureUpdateFromDDS(_texture, _buffer, _bufferSize, _offset, _byteSize);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}