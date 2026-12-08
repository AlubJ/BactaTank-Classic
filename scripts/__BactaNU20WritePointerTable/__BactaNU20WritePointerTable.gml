// Feather disable all

/// The PNTR table at its count position, entries are stored relative to themselves
/// @self __BactaClassNU20
function __BactaNU20WritePointerTable(_offset, _locations)
{
    var _count = array_length(_locations);
    
    buffer_jump(__write.buffer, _offset);
    buffer_write(__write.buffer, buffer_u32, _count);
    
    var _i = 0;
    repeat (_count)
    {
        var _entry = buffer_tell(__write.buffer);
        buffer_write(__write.buffer, buffer_s32, _locations[_i] - _entry);
        
        _i++;
    }
    
    buffer_jump(__write.buffer, 0);
}
