// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogMaterials()
{
    var _materials = __GetObjects("material");
    
    LaunchLog($"[Import] Materials: {array_length(_materials)}");
    
    var _i = 0;
    repeat (array_length(_materials))
    {
        var _material = _materials[_i];
        
        LaunchLog($"[Import]     {_i}: texture {_material.textureIndex}, vertex format 0x{BactaToHex(_material.vertexFormat)}");
        
        _i++;
    }
}
