// Feather disable all

/// @self BactaNU20
function __BactaNU20ToModelTextures(_model)
{
    var _targets = __GetObject(__registry.root.textures) ?? [  ];
    
    var _firstSlot = array_create(array_length(__data.textures), -1);
    
    var _slot = 0;
    repeat (array_length(__data.textureSlotMap))
    {
        var _index = __data.textureSlotMap[_slot];
        
        if (_index >= 0 && _firstSlot[_index] < 0)
        {
            _firstSlot[_index] = _slot;
        }
        
        _slot++;
    }
    
    var _i = 0;
    repeat (array_length(__data.textures))
    {
        var _source = __data.textures[_i];
        var _texture = new BactaTexture();
        
        _texture.data = _source.data;
        _texture.width = _source.width;
        _texture.height = _source.height;
        _texture.mipCount = _source.mipCount;
        _texture.cubemap = _source.cubemap;
        _texture.checksum = variable_clone(_source.checksum);
        _texture.flags = _source.flags;
        
        var _entry = (_firstSlot[_i] >= 0) ? __GetObject(_targets[_firstSlot[_i]]) : undefined;
        
        if (_entry != undefined)
        {
            __CopyFields(_texture, _entry, [  ]);
        }
        
        array_push(_model.__textures, _texture);
        
        _i++;
    }
}