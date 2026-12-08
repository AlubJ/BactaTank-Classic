// Feather disable all

function __BactaNU20DisplayItemFields()
{
    return [
        { name: "itemType", offset: 0x00, type: buffer_u8 },
        { name: "itemId",   offset: 0x01, type: buffer_u8 },
        { name: "itemSize", offset: 0x02, type: buffer_s16 },
        { name: "next",     offset: 0x04, type: "ptr" },
        { name: "param0",   offset: 0x08, type: buffer_u32 },
        { name: "param1",   offset: 0x0C, type: buffer_u32 },
    ];
}