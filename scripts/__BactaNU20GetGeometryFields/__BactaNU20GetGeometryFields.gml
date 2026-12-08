// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20GetGeometryFields()
{
    return (__file.version >= 2) ? _system.__nu20GeometryFields : _system.__nu20GeometryFieldsV1;
}