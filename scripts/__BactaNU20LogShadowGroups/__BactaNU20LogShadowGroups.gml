// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogShadowGroups()
{
    var _groups = __GetObjects("shadowGroup");
    
    LaunchLog($"[Import] Shadow groups: {array_length(_groups)}");
    
    var _i = 0;
    repeat (array_length(_groups))
    {
        var _group = _groups[_i];
        
        LaunchLog($"[Import]     {_i}: {_group.ellipseCount} ellipses, {_group.cylinderCount} cylinders, bone {_group.bone}");
        
        _i++;
    }
}
