// Feather disable all

function __BactaModelReadBlock(_buffer, _size, _stored, _what)
{
    var _position = buffer_tell(_buffer);
    
    if (_position + _stored > buffer_get_size(_buffer))
    {
        __BactaFail($"{_what} runs past the end of the file.");
    }
    
    var _block = buffer_create(max(1, _stored), buffer_fixed, 1);
    buffer_copy(_buffer, _position, _stored, _block, 0);
    buffer_seek(_buffer, buffer_seek_start, _position + _stored);
    
    if (_size <= _stored)
    {
        return _block;
    }
    
    var _unpacked = buffer_decompress(_block);
    buffer_delete(_block);
    
    if (_unpacked < 0 || buffer_get_size(_unpacked) != _size)
    {
        if (_unpacked >= 0)
        {
            buffer_delete(_unpacked);
        }
        
        __BactaFail($"{_what} couldn't be decompressed.");
    }
    
    return _unpacked;
}