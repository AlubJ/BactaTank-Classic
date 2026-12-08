// Feather disable all

function __BactaNU20RoomFields()
{
    return [
        { name: "instances",     offset: 0x00, type: "ptr" },        // into roomInstances
        { name: "planes",        offset: 0x04, type: "ptr" },        // into roomPlanes
        { name: "portals",       offset: 0x08, type: "ptr" },        // into portalIndices
        { name: "instanceCount", offset: 0x0C, type: buffer_s16 },
        { name: "planeCount",    offset: 0x0E, type: buffer_u8 },
        { name: "portalCount",   offset: 0x0F, type: buffer_u8 },
        { name: "flags",         offset: 0x10, type: buffer_u8 },
        { name: "priority",      offset: 0x14, type: buffer_u8 },
    ];
}