// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20GetTextureIndex(_slot)
{
    if (_slot < 0)
    {
        return -1;
    }
    
    if (_slot >= array_length(__data.textureSlotMap))
    {
        __BactaAlert($"Texture slot {_slot} is out of range {array_length(__data.textureSlotMap)} slots.");
        return -1;
    }
    
    return __data.textureSlotMap[_slot];
}
