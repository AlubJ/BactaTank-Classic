// Feather disable all

function __BactaNU20ShadowGroupFields()
{
    return [
        { name: "ellipses",      offset: 0x00, type: "ptr" },
        { name: "cylinders",     offset: 0x04, type: "ptr" },
        { name: "meshes",        offset: 0x08, type: "ptr" },
        { name: "ellipseCount",  offset: 0x0C, type: buffer_u8, derived: true },
        { name: "cylinderCount", offset: 0x0D, type: buffer_u8, derived: true },
        { name: "meshCount",     offset: 0x0E, type: buffer_u8, derived: true },
        { name: "bone",          offset: 0x0F, type: buffer_u8 },
    ];
}