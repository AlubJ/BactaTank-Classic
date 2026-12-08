// Feather disable all

function __BactaTextureDDSInfo(_buffer)
{
    buffer_jump(_buffer, 12);
    var _height = buffer_read(_buffer, buffer_u32);
    var _width = buffer_read(_buffer, buffer_u32);
    
    buffer_jump(_buffer, 28);
    var _mipCount = max(1, buffer_read(_buffer, buffer_u32));
    
    buffer_jump(_buffer, 84);
    var _fourCC = buffer_read_chars(_buffer, 4);
    
    buffer_jump(_buffer, 112);
    var _caps2 = buffer_read(_buffer, buffer_u32);
    
    buffer_jump(_buffer, 0);
    
    return {
        width: _width,
        height: _height,
        mipCount: _mipCount,
        fourCC: _fourCC,
        cubemap: (_caps2 & 0x200) != 0,
    };
}