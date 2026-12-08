// Feather disable all

function __BactaNU20GeometryFieldsV1()
{
    return [
        { name: "primitiveType",  offset: 0x00, type: buffer_u32, "default": 6 },
        { name: "triangleCount",  offset: 0x04, type: buffer_u16, derived: true },
        { name: "vertexStride",   offset: 0x06, type: buffer_u16, derived: true },
        { name: "bones",          offset: 0x08, type: buffer_u8, count: 8 },
        { name: "vertexOffset",   offset: 0x10, type: buffer_s32, derived: true },
        { name: "vertexCount",    offset: 0x14, type: buffer_s32, derived: true },
        { name: "indexOffset",    offset: 0x18, type: buffer_s32, derived: true },
        { name: "indexBuffer",    offset: 0x1C, type: buffer_s32, derived: true },
        { name: "streamCount",    offset: 0x20, type: buffer_s32, "default": 1 }, // always 1?
        { name: "vertexBuffer",   offset: 0x24, type: buffer_s32, derived: true },
        { name: "streamBuffers",  offset: 0x28, type: buffer_s32, count: 8, "default": -1 },
    ];
}