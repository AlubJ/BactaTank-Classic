// Feather disable all

/// @self BactaNU20
function __BactaNU20ReadDataBuffers(_position, _out)
{
    buffer_jump(__buffer, _position);
    var _count = buffer_read(__buffer, buffer_u16);
    
    repeat (_count)
    {
        var _size = buffer_read(__buffer, buffer_u32) & 0x7FFFFFFF;
        var _offset = buffer_tell(__buffer);
        
        if (_offset + _size > buffer_get_size(__buffer))
        {
            __BactaFail($"Data buffer at {_offset} of {_size} bytes runs past the end of the file.");
            break;
        }
        
        array_push(_out, { offset: _offset, size: _size });
        buffer_hop(__buffer, _size);
    }
    
    _position = buffer_tell(__buffer);
    buffer_jump(__buffer, 0);
    
    return _position;
}