// Feather disable all

function __BactaNU20BoneFields()
{
    return [
        { name: "matrix",           offset: 0x00, type: buffer_f32, count: 16, "default": [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1] },
        { name: "locatorOffset",    offset: 0x40, type: buffer_f32, count: 3 },
        { name: "name",             offset: 0x4C, type: "ptr" },
        { name: "parent",           offset: 0x50, type: buffer_s8 },
        { name: "flags",            offset: 0x51, type: buffer_u8 },
    ];
}