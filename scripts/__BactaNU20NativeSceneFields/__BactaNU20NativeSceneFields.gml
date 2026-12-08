// Feather disable all

function __BactaNU20NativeSceneFields()
{
    return [
        { name: "vertexBufferCount", offset: 0x00, type: buffer_u16 },
        { name: "vertexBufferSlots", offset: 0x04, type: "ptr" },
        { name: "indexBufferCount",  offset: 0x08, type: buffer_u16 },
        { name: "indexBufferSlots",  offset: 0x0C, type: "ptr" },
        { name: "geometries",        offset: 0x10, type: "ptr" },
        { name: "geometryCount",     offset: 0x14, type: buffer_s32 },
        { name: "faceOns",           offset: 0x18, type: "ptr" },
        { name: "faceOnCount",       offset: 0x1C, type: buffer_s32 },
    ];
}