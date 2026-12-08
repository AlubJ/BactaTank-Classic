// Feather disable all

function __BactaNU20TextureAnimationFields()
{
    return [
        { name: "next",          offset: 0x00, type: "ptr" },
        { name: "prev",          offset: 0x04, type: "ptr" },
        { name: "idIndex",       offset: 0x08, type: buffer_u32 },
        { name: "idCount",       offset: 0x0C, type: buffer_s16 },
        { name: "flags",         offset: 0x0E, type: buffer_u8 },
        { name: "materialIndex", offset: 0x10, type: buffer_u32 },
        { name: "env",           offset: 0x14, type: "ptr" },
        { name: "name",          offset: 0x18, type: "ptr" },
        { name: "programName",   offset: 0x1C, type: "ptr" },
    ];
}