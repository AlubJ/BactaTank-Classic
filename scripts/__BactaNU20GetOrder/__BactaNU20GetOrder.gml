// Feather disable all

/// @self BactaNU20
function __BactaNU20GetOrder()
{
    var _size  = buffer_get_size(__buffer);
    var _first = buffer_read(__buffer, buffer_u32);
    
    buffer_jump(__buffer, 0);
    
    if (_first == BACTA_NU20_IDENT)
    {
        __file.nu20Offset = 0;
        return BACTA_NU20_ORDER_FIRST;
    }
    
    var _offset = _first + 4;
    
    if (_offset + BACTA_NU20_HEADER_SIZE > _size)
    {
        __BactaFail($"NU20 file invalid: data size {_first} points past the end of the file.");
    }
    
    if (buffer_peek(__buffer, _offset, buffer_u32) != BACTA_NU20_IDENT)
    {
        __BactaFail($"NU20 file invalid: no NU20 ident at {_offset}.");
    }
    
    __file.nu20Offset = _offset;
    return BACTA_NU20_ORDER_LAST;
}