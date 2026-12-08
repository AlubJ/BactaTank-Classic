// Feather disable all

function __BactaNU20SplineFields()
{
    return [
        { name: "pointCount", offset: 0x00, type: buffer_s16 },
        { name: "pointSize",  offset: 0x02, type: buffer_u16 },
        { name: "name",       offset: 0x04, type: "ptr" },
        { name: "points",     offset: 0x08, type: "ptr" },
    ];
}