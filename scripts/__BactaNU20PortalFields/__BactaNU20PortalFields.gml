// Feather disable all

function __BactaNU20PortalFields()
{
    return [
        { name: "plane",       offset: 0x00, type: buffer_f32, count: 4 },
        { name: "vertices",    offset: 0x10, type: "ptr" },
        { name: "vertexCount", offset: 0x14, type: buffer_s16 },
        { name: "frontRoom",   offset: 0x16, type: buffer_u16 },
        { name: "backRoom",    offset: 0x18, type: buffer_u16 },
        { name: "id",          offset: 0x1A, type: buffer_s8 },
        { name: "activeFlags", offset: 0x1C, type: buffer_u32 },
    ];
}