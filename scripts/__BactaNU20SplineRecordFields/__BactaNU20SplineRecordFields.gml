// Feather disable all

function __BactaNU20SplineRecordFields()
{
    return [
        { name: "pointCount", offset: 0x00, type: buffer_s16 },
        { name: "pointSize",  offset: 0x02, type: buffer_u16 },
        { name: "name",       offset: 0x04, type: "ptr" },
    ];
}