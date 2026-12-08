// Feather disable all

function __BactaNU20TextureFieldsV2()
{
    return [
        { name: "width",     offset: 0x00, type: buffer_s32 },
        { name: "height",    offset: 0x04, type: buffer_s32 },
        { name: "checksum",  offset: 0x08, type: buffer_u8, count: 16 },
        { name: "refCount",  offset: 0x18, type: buffer_s32 },
        { name: "imageData", offset: 0x1C, type: buffer_u32 },
        { name: "size",      offset: 0x20, type: buffer_u32 },
        { name: "platform",  offset: 0x24, type: buffer_u32 },
    ];
}