// Feather disable all

/// @self BactaNU20
function __BactaNU20ParsePortals()
{
    __ParseStructArray("portal", __registry.root.portals, __registry.root.portalCount, 0x20, _system.__nu20PortalFields);
    __ParseStructArray("room", __registry.root.rooms, __registry.root.roomCount, 0x18, _system.__nu20RoomFields);
    
    __RegisterData("roomInstances", __registry.root.roomInstances, __registry.root.roomInstanceCount * 2);
    __RegisterData("roomPlanes", __registry.root.roomPlanes, __registry.root.roomPlaneCount * 0x10);
    __RegisterData("portalVertices", __registry.root.portalVertices, __registry.root.portalVertexCount * 0x0C);
    __RegisterData("portalIndices", __registry.root.portalIndices, __registry.root.portalIndexCount * 2);
}