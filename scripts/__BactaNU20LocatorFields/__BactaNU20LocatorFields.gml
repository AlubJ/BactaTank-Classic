// Feather disable all

function __BactaNU20LocatorFields()
{
    return [
        { name: "matrix", offset: 0x00, type: buffer_f32, count: 16, "default": [1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1] },
        { name: "name",   offset: 0x40, type: "ptr" }, // garbage-encoded: toolBase + NTBL string offset
        { name: "bone",   offset: 0x44, type: buffer_u8 },
    ];
}