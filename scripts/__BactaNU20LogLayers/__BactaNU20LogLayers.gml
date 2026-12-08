// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogLayers()
{
    var _layers = __GetObjects("layer");
    
    LaunchLog($"[Import] Layers: {array_length(_layers)}");
    
    var _i = 0;
    repeat (array_length(_layers))
    {
        var _layer = _layers[_i];
        
        var _flags = "";
        _flags += (_layer.static != 0) ? "S" : "-";
        _flags += (_layer.skinned != 0) ? "K" : "-";
        _flags += (_layer.staticBlend != 0) ? "s" : "-";
        _flags += (_layer.skinnedBlend != 0) ? "k" : "-";
        
        var _name = (_layer.name != 0) ? __ReadString(_layer.name) : "(unused)";
        
        LaunchLog($"[Import]     {_i}: [{_flags}] {_name}");
        
        _i++;
    }
    
    var _pools = __GetObjects("hspecialPool");
    
    if (array_length(_pools) > 0)
    {
        var _pool = _pools[0];
        LaunchLog($"[Import] HSpecials: {array_length(__GetObjects("hspecial"))} used, {_pool.count} pooled, pool garbage 0x{BactaToHex(_pool.garbageTarget & 0xFFFFFFFF)}");
    }
}
