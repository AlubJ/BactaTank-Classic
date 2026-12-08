// Feather disable all

function BactaMeshSave(_mesh, _path)
{
    __BactaJsonSave({
        magic: BACTA_MESH_MAGIC,
        version: BACTA_MESH_VERSION,
        mesh: BactaMeshSerialize(_mesh),
    }, _path);
}