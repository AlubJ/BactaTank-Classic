// Feather disable all

function BactaMeshLoad(_path)
{
    var _data = __BactaJsonLoad(_path, "mesh");
    
    __BactaJsonCheckHeader(_data, BACTA_MESH_MAGIC, BACTA_MESH_VERSION, "mesh");
    
    return BactaMeshDeserialize(_data[$ "mesh"]);
}