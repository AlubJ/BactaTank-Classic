// Feather disable all

function BactaFromRGBA32(_value)
{
    return [
        (_value & 0xFF) / 255,
        ((_value >> 8) & 0xFF) / 255,
        ((_value >> 16) & 0xFF) / 255,
        ((_value >> 24) & 0xFF) / 255,
    ];
}