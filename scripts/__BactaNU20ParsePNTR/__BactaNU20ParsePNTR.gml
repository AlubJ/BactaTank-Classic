// Feather disable all

/// @self BactaNU20
function __BactaNU20ParsePNTR()
{
    buffer_jump(__file.nu20Buffer, __file.pntrOffset);
    var _count = buffer_read(__file.nu20Buffer, buffer_u32);
    
    __registry.pointerLocations = array_create(_count, 0);
    __registry.pointerTargets = array_create(__file.nu20Size >> 2, undefined);
    
    var _i = 0;
    repeat (_count)
    {
        var _location = buffer_read_pointer(__file.nu20Buffer);
        
        if (_location <= 0 || _location + 4 > __file.nu20Size || (_location & 3) != 0)
        {
            __BactaFail($"PNTR entry {_i} points to an invalid location {_location}.");
        }
        
        __registry.pointerLocations[_i] = _location;
        __registry.pointerTargets[_location >> 2] = buffer_peek_pointer(__file.nu20Buffer, _location);
        
        _i++;
    }
    
    buffer_jump(__file.nu20Buffer, 0);
    
    LaunchLog($"[Import] Read {_count} pointers");
}