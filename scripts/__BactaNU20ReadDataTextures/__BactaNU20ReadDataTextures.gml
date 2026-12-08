// Feather disable all

/// @self BactaNU20
function __BactaNU20ReadDataTextures(_position)
{
    var _targets = __GetObject(__registry.root.textures) ?? [  ];
    var _slotCount = array_length(_targets);
    
    __data.textures = [  ];
    __data.textureSlotMap = array_create(_slotCount, -1);
    
    buffer_jump(__buffer, _position);
    
    if (__file.version <= 2)
    {
        var _count = buffer_read(__buffer, buffer_u16) & 0x7FFF;
        
        if (_count != _slotCount)
        {
            __BactaAlert($"Texture count mismatch: Data section has {_count}, NU20 has {_slotCount}.");
        }
    }
    
    var _padding = 0;
    
    var _slot = 0;
    repeat (_slotCount)
    {
        if (_padding > 0)
        {
            __data.textureSlotMap[_slot] = array_length(__data.textures) - 1;
            _padding--;
        }
        else
        {
            var _entry = __GetObject(_targets[_slot]);
            
            var _texture = {
                checksum: (_entry != undefined) ? _entry.checksum : array_create(16, 0),
                width: 0,
                height: 0,
                mipCount: 0,
                format: 0,
                flags: 0,
                cubemap: false,
                data: undefined,
            };
            
            var _size = 0;
            
            if (__file.version <= 2)
            {
                var _width = buffer_read(__buffer, buffer_s32);
                
                _texture.width = abs(_width);
                _texture.height = buffer_read(__buffer, buffer_s32);
                _texture.mipCount = buffer_read(__buffer, buffer_s32);
                _texture.format = buffer_read(__buffer, buffer_s32);
                _texture.flags = buffer_read(__buffer, buffer_s32);
                _texture.cubemap = (_width < 0);
                
                _size = buffer_read(__buffer, buffer_s32);
            }
            else if (_entry != undefined)
            {
                _texture.width = _entry.width;
                _texture.height = _entry.height;
                _texture.mipCount = _entry.mipCount;
                _texture.format = _entry.format;
                _texture.cubemap = (_entry.cubemap != 0);
                
                _size = _entry.size;
            }
            
            if (_size > 0)
            {
                _texture.data = buffer_create(_size, buffer_fixed, 1);
                buffer_copy(__buffer, buffer_tell(__buffer), _size, _texture.data, 0);
                buffer_hop(__buffer, _size);
            }
            
            if (_texture.cubemap)
            {
                _padding = 5;
            }
            
            __data.textureSlotMap[_slot] = array_length(__data.textures);
            array_push(__data.textures, _texture);
        }
        
        _slot++;
    }
    
    _position = buffer_tell(__buffer);
    buffer_jump(__buffer, 0);
    
    return _position;
}