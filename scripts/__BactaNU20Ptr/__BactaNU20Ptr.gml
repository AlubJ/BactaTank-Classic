// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20Ptr(_location)
{
    if ((_location & 3) != 0 || _location < 0 || _location >= __file.nu20Size)
    {
        return undefined;
    }
    
    return __registry.pointerTargets[_location >> 2];
}
