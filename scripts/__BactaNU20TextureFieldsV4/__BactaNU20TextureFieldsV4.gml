// Feather disable all

function __BactaNU20TextureFieldsV4()
{
    return [
        { name: "width",    offset: 0x00, type: buffer_u32 },
        { name: "height",   offset: 0x04, type: buffer_u32 },
        { name: "checksum", offset: 0x08, type: buffer_u8, count: 16 },
        // 0x18 - 0x33 runtime and null pointers
        { name: "cubemap",  offset: 0x34, type: buffer_u32 },
        { name: "format",   offset: 0x38, type: buffer_u32 }, // 1 = DXT1, 6 = DXT5
        { name: "mipCount", offset: 0x40, type: buffer_u32 },
        { name: "size",     offset: 0x44, type: buffer_u32 },
    ];
}