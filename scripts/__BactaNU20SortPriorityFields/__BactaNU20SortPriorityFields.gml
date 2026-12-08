// Feather disable all

function __BactaNU20SortPriorityFields()
{
    return [
        { name: "sortKey",       offset: 0x00, type: buffer_s32 },
        { name: "items",         offset: 0x04, type: "ptr" },
        { name: "unknown08",     offset: 0x08, type: "ptr" },
        { name: "unknown0C",     offset: 0x0C, type: "ptr" },
        { name: "self",          offset: 0x10, type: "ptr" },
        { name: "unknown18",     offset: 0x18, type: "ptr" },
        { name: "flags",         offset: 0x14, type: buffer_u32 },
        { name: "scene",         offset: 0x1C, type: "ptr" },
        { name: "materialCount", offset: 0x20, type: buffer_u16 },
        { name: "firstMaterial", offset: 0x22, type: buffer_u16 },
    ];
}