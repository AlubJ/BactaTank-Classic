// Feather disable all

function __BactaNU20DisplayListFields()
{
    return [
        { name: "scene",         offset: 0x00, type: "ptr" },
        { name: "materialIndex", offset: 0x04, type: buffer_s32 },
        { name: "renderState",   offset: 0x08, type: "ptr" },
        { name: "materialItem",  offset: 0x0C, type: "ptr" },
        { name: "headFirst",     offset: 0x10, type: "ptr" },
        { name: "headLast",      offset: 0x14, type: "ptr" },
        { name: "dynamicItem",   offset: 0x18, type: "ptr" },
        { name: "textureSlots",  offset: 0x1C, type: buffer_u32 },
        { name: "bitfield",      offset: 0x20, type: buffer_u32 },
        { name: "unknown24",     offset: 0x24, type: "ptr" },
        { name: "unknown28",     offset: 0x28, type: "ptr" },
        { name: "unknown2C",     offset: 0x2C, type: "ptr" },
        { name: "unknown30",     offset: 0x30, type: "ptr" },
    ];
}