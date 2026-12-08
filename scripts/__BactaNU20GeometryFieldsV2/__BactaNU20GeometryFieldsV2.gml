// Feather disable all

function __BactaNU20GeometryFieldsV2()
{
    return [
        { name: "primitiveType",        offset: 0x00, type: buffer_u32, "default": 6 },
        { name: "triangleCount",        offset: 0x04, type: buffer_s32, derived: true },
        { name: "vertexStride",         offset: 0x08, type: buffer_u16, derived: true },
        { name: "bones",                offset: 0x0A, type: buffer_u8, count: 8 },
        { name: "vertexOffset",         offset: 0x14, type: buffer_s32, derived: true },
        { name: "vertexCount",          offset: 0x18, type: buffer_s32, derived: true },
        { name: "indexOffset",          offset: 0x1C, type: buffer_s32, derived: true },
        { name: "indexBuffer",          offset: 0x20, type: buffer_s32, derived: true },
        { name: "vertexBuffer",         offset: 0x24, type: buffer_s32, derived: true },
        { name: "dynamicBufferCount",   offset: 0x28, type: buffer_s32, derived: true },
        { name: "dynamicBuffers",       offset: 0x2C, type: "ptr" },
    ];
}