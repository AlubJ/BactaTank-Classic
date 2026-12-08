// Feather disable all

function BactaTextureCreatePlaceholder()
{
    static _size = 16;
    static _mipCount = 5;
    
    var _blocks = 16 + 4 + 1 + 1 + 1;
    var _buffer = buffer_create(128 + _blocks * 8, buffer_fixed, 1);
    
    // Header
    buffer_write(_buffer, buffer_u32, 0x20534444);              // "DDS "
    buffer_write(_buffer, buffer_u32, 124);                     // header size
    buffer_write(_buffer, buffer_u32, 0x000A1007);              // caps, height, width, pixel format, mip count, linear size
    buffer_write(_buffer, buffer_u32, _size);                   // height
    buffer_write(_buffer, buffer_u32, _size);                   // width
    buffer_write(_buffer, buffer_u32, (_size * _size) div 2);   // top level size
    buffer_write(_buffer, buffer_u32, 0);                       // depth
    buffer_write(_buffer, buffer_u32, _mipCount);
    
    repeat (11)
    {
        buffer_write(_buffer, buffer_u32, 0);
    }
    
    buffer_write(_buffer, buffer_u32, 32);                      // pixel format size
    buffer_write(_buffer, buffer_u32, 0x4);                     // four CC
    buffer_write(_buffer, buffer_u32, 0x31545844);              // "DXT1"
    
    repeat (5)
    {
        buffer_write(_buffer, buffer_u32, 0);                   // bit count and masks
    }
    
    buffer_write(_buffer, buffer_u32, 0x00401008);              // texture, complex, mipmap
    
    repeat (4)
    {
        buffer_write(_buffer, buffer_u32, 0);
    }
    
    repeat (_blocks)
    {
        buffer_write(_buffer, buffer_u32, 0xFFFFFFFF);
        buffer_write(_buffer, buffer_u32, 0);
    }
    
    buffer_jump(_buffer, 0);
    
    var _texture = new BactaTexture();
    _texture.data = _buffer;
    _texture.width = _size;
    _texture.height = _size;
    _texture.mipCount = _mipCount;
    
    return _texture;
}