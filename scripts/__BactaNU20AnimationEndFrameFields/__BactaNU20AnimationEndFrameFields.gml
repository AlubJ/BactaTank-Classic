// Feather disable all

function __BactaNU20AnimationEndFrameFields()
{
    return [
        { name: "keyCount", offset: 0x00, type: buffer_u16 },
        { name: "endFrame", offset: 0x02, type: buffer_u16 },
        { name: "times",    offset: 0x04, type: "ptr" },
        { name: "values",   offset: 0x08, type: "ptr" },
    ];
}