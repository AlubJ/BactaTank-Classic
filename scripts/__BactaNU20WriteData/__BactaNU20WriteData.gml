// Feather disable all

/// @self BactaNU20
function __BactaNU20WriteData()
{
    var _data = buffer_create(0x10000, buffer_grow, 1);
    var _textures = __export.model.__textures;
    
    __export.textureBytes = 0;
    
    buffer_jump(_data, 0);
    
    if (__file.version <= 2)
    {
        buffer_write(_data, buffer_u16, array_length(__export.textureSlots));
    }
    
    var _i = 0;
    repeat (array_length(_textures))
    {
        var _texture = _textures[_i];
        var _size = (_texture.data != undefined) ? buffer_get_size(_texture.data) : 0;
        
        if (__file.version <= 2)
        {
            buffer_write(_data, buffer_s32, _texture.cubemap ? -_texture.width : _texture.width);
            buffer_write(_data, buffer_s32, _texture.height);
            buffer_write(_data, buffer_s32, _texture.mipCount);
            buffer_write(_data, buffer_s32, __GetTextureFormatCode(__DDSFourCC(_texture.data)));
            buffer_write(_data, buffer_s32, _texture.flags);
            buffer_write(_data, buffer_s32, _size);
        }
        
        if (_size > 0)
        {
            var _at = buffer_tell(_data);
            buffer_copy(_texture.data, 0, _size, _data, _at);
            buffer_jump(_data, _at + _size);
        }
        
        __export.textureBytes += _size;
        _i++;
    }
    
    buffer_write(_data, buffer_u16, array_length(__encode.vertexBuffers));
    
    _i = 0;
    repeat (array_length(__encode.vertexBuffers))
    {
        var _group = __encode.vertexBuffers[_i];
        var _total = 0;
        
        var _j = 0;
        repeat (array_length(_group.buffers))
        {
            _total += _group.buffers[_j].size;
            _j++;
        }
        
        buffer_write(_data, buffer_u32, _total);
        
        _j = 0;
        repeat (array_length(_group.buffers))
        {
            var _part = _group.buffers[_j];
            var _at = buffer_tell(_data);
            
            buffer_copy(_part.buffer, 0, _part.size, _data, _at);
            buffer_jump(_data, _at + _part.size);
            
            _j++;
        }
        
        _i++;
    }
    
    buffer_write(_data, buffer_u16, 1);
    buffer_write(_data, buffer_u32, array_length(__encode.indices) * 2);
    
    _i = 0;
    repeat (array_length(__encode.indices))
    {
        buffer_write(_data, buffer_u16, __encode.indices[_i]);
        _i++;
    }
    
    var _end = buffer_tell(_data);
    buffer_resize(_data, _end);
    buffer_jump(_data, 0);
    
    return _data;
}