// Feather disable all

/// @self BactaNU20
function __BactaNU20RegisterLodList(_offset)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset) || __registry.table[$ string(_offset)] != undefined)
    {
        return;
    }
    
    // Zero terminated list of f32 distances
    var _count = 0;
    buffer_jump(__file.nu20Buffer, _offset);
    
    repeat ((__file.nu20Size - _offset) >> 2)
    {
        _count++;
        
        if (buffer_read(__file.nu20Buffer, buffer_f32) == 0)
        {
            break;
        }
    }
    
    buffer_jump(__file.nu20Buffer, 0);
    
    __RegisterData("lodList", _offset, _count * 4);
}