// Feather disable all

/// @self BactaNU20
function __BactaNU20EmitTextures(_model)
{
    var _textures = _model.__textures;
    var _table = __GetTextureFields();
    
    __export.slotOfTexture = array_create(array_length(_textures), -1);
    __export.textureSlots = [  ];
    
    var _i = 0;
    repeat (array_length(_textures))
    {
        var _texture = _textures[_i];
        var _fields = __FieldsFromEntity(_texture, _table);
        
        if (__file.version >= 3)
        {
            _fields.cubemap = _texture.cubemap ? 1 : 0;
            _fields.format = __GetTextureFormatCode(__DDSFourCC(_texture.data));
            _fields.size = (_texture.data != undefined) ? buffer_get_size(_texture.data) : 0;
            
            __BactaNU20TextureGapDefaultsV4(_fields, _texture.cubemap);
        }
        else
        {
            var _names = struct_get_names(_fields);
            
            var _n = 0;
            repeat (array_length(_names))
            {
                var _prefix = string_copy(_names[_n], 1, 4);
                
                if (_prefix == "unk_" || _prefix == "ptr_")
                {
                    struct_remove(_fields, _names[_n]);
                }
                
                _n++;
            }
        }
        
        __export.slotOfTexture[_i] = array_length(__export.textureSlots);
        array_push(__export.textureSlots, __Ref(__Emit("TST0", "texture", __GetTextureSize(), _table, _fields)));
        
        if (_texture.cubemap)
        {
            if (__file.version >= 3)
            {
                repeat (4)
                {
                    __Emit("TST0", "texturePadding", 0x80, _table, __BactaFieldsBlank(_table));
                }
                
                var _shared = __BactaFieldsBlank(_table);
                _shared.unk_02C = [0x10, 0, 0, 0];
                
                var _sharedRef = __Ref(__Emit("TST0", "texturePadding", 0x80, _table, _shared));
                
                repeat (5)
                {
                    array_push(__export.textureSlots, _sharedRef);
                }
            }
            else
            {
                _texture.GenerateChecksum();
                var _k = 1;
                repeat (5)
                {
                    var _padding = __BactaFieldsBlank(_table);
                    _padding.checksum = variable_clone(_texture.checksum);
                    _padding.checksum[15] = (_padding.checksum[15] + _k) & 0xFF;
                    
                    array_push(__export.textureSlots, __Ref(__Emit("TST0", "texturePadding", 0x28, _table, _padding)));
                    _k++;
                }
            }
        }
        
        _i++;
    }
}