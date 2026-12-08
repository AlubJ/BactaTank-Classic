// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogBones()
{
    var _bones = __GetObjects("bone");
    
    LaunchLog($"[Import] Bones: {array_length(_bones)}");
    
    var _i = 0;
    repeat (array_length(_bones))
    {
        var _bone = _bones[_i];
        
        LaunchLog($"[Import]     {_i}: {__ReadString(_bone.name)}, parent {_bone.parent}");
        
        _i++;
    }
}
