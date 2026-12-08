// Feather disable all

function __BactaNU20ClipObjectFields()
{
    return [
        { name: "count",     offset: 0x00, type: buffer_s32 },
        { name: "materials", offset: 0x04, type: "ptr" },
        { name: "items",     offset: 0x08, type: "ptr" },
    ];
}