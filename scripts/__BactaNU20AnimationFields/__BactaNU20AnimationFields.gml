// Feather disable all

function __BactaNU20AnimationFields()
{
    return [
        { name: "magic",         offset: 0x00, type: buffer_u32 },
        { name: "nodeCount",     offset: 0x04, type: buffer_u16 },
        { name: "keyCount",      offset: 0x06, type: buffer_u16 },
        { name: "keyStride",     offset: 0x08, type: buffer_u16 },
        { name: "frameCount",    offset: 0x0A, type: buffer_u16 },
        { name: "curveCount",    offset: 0x0C, type: buffer_u16 },
        { name: "firstFrame",    offset: 0x0E, type: buffer_u16 },
        { name: "endFrame",      offset: 0x10, type: buffer_u8 },
        { name: "constantIndex", offset: 0x11, type: buffer_u8 },
        { name: "flags",         offset: 0x12, type: buffer_u16 },
        { name: "nextBlock",     offset: 0x14, type: buffer_u16 },
        { name: "declaredEnd",   offset: 0x16, type: buffer_u16 },
        { name: "unknown18",     offset: 0x18, type: "ptr" },
        { name: "minimum",       offset: 0x1C, type: buffer_f32 },
        { name: "scale",         offset: 0x20, type: buffer_f32 },
        { name: "scaleMinimum",  offset: 0x24, type: "ptr" },
        { name: "constants",     offset: 0x28, type: "ptr" },
        { name: "curveTypes",    offset: 0x2C, type: "ptr" },
        { name: "keys",          offset: 0x30, type: "ptr" },
        { name: "nodeFlags",     offset: 0x34, type: "ptr" },
        { name: "unknown38",     offset: 0x38, type: "ptr" },
        // ANI9 has one more pointer at 0x3C, the gap reader picks it up as ptr_03C
    ];
}