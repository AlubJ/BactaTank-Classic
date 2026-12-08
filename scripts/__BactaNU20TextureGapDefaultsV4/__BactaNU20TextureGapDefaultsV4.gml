// Feather disable all

function __BactaNU20TextureGapDefaultsV4(_fields, _cubemap)
{
    var _tail = array_create(48, 0);
    _tail[0] = 3;
    _tail[4] = 1;
    
    var _defaults = {
        unk_018: array_create(4, 0),
        ptr_01C: 0,
        unk_020: array_create(8, 0),
        ptr_028: 0,
        unk_02C: [ _cubemap ? 8 : 0x10, 0, 0, 0 ],
        ptr_030: 0,
        ptr_03C: 0,
        unk_048: array_create(4, 0),
        ptr_04C: 0,
        unk_050: _tail,
    };
    
    var _names = struct_get_names(_defaults);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        if (!struct_exists(_fields, _names[_i]))
        {
            _fields[$ _names[_i]] = _defaults[$ _names[_i]];
        }
        
        _i++;
    }
}