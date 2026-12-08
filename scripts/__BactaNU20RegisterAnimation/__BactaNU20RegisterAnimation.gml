// Feather disable all

/// @self BactaNU20
function __BactaNU20RegisterAnimation(_offset)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    buffer_jump(__file.nu20Buffer, _offset);
    var _magic = buffer_read(__file.nu20Buffer, buffer_u32);
    buffer_jump(__file.nu20Buffer, 0);
    
    if (_magic != BACTA_NU20_ANI5 && _magic != BACTA_NU20_ANI9)
    {
        __BactaAlert($"Unknown animation magic 0x{BactaToHex(_magic)} at {_offset}.");
        return;
    }
    
    var _size = (_magic == BACTA_NU20_ANI9) ? 0x40 : 0x3C;
    
    __RegisterFields("animation", _offset, _size, _system.__nu20AnimationFields);
}