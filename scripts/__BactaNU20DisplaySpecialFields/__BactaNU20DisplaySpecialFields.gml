// Feather disable all

function __BactaNU20DisplaySpecialFields()
{
    return [
        { name: "instanceMatrix",    offset: 0x00, type: buffer_f32, count: 16 },
        { name: "localMatrix",       offset: 0x40, type: buffer_f32, count: 16 },
        { name: "boundsMin",         offset: 0x80, type: buffer_f32, count: 4 },
        { name: "boundsMax",         offset: 0x90, type: buffer_f32, count: 4 },
        { name: "sphere",            offset: 0xA0, type: buffer_f32, count: 4 },
        { name: "clipObject",        offset: 0xB0, type: "ptr" },
        { name: "name",              offset: 0xB4, type: "ptr" },
        { name: "flags",             offset: 0xB8, type: buffer_u32 },
        { name: "lodRanges",         offset: 0xBC, type: "ptr" },
        { name: "boundsIndex",       offset: 0xC0, type: buffer_s32 },
        { name: "instanceAnimation", offset: 0xC4, type: "ptr" },
        { name: "windShear",         offset: 0xC8, type: buffer_s16 },
        { name: "windSpeed",         offset: 0xCA, type: buffer_s16 },
        { name: "unknownCC",         offset: 0xCC, type: "ptr" },
    ];
}