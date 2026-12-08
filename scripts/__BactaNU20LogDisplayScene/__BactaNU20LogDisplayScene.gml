// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogDisplayScene()
{
    var _scene = __GetObject(__registry.root.displayScene);
    
    if (_scene == undefined)
    {
        return;
    }
    
    LaunchLog($"[Import] Display scene: {_scene.itemCount} items, {_scene.clipObjectCount} clip objects, {_scene.materialCount} materials, {_scene.specialCount} specials, {_scene.sortPriorityCount} sort priorities");
    LaunchLog($"[Import]     {array_length(__GetObjects("materialAnimation"))} material animations");
}
