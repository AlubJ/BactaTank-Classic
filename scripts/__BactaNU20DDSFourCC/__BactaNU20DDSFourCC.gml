// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20DDSFourCC(_buffer)
{
    if (_buffer == undefined || buffer_get_size(_buffer) < 0x80)
    {
        return "";
    }
    
    buffer_jump(_buffer, 0x54);
    var _fourCC = buffer_read_chars(_buffer, 4);
    buffer_jump(_buffer, 0);
    
    return _fourCC;
}
