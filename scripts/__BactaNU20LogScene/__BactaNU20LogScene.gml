// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogScene()
{
    LaunchLog($"[Import] Instance ids: {__registry.root.instanceIdCount}");
    
    var _splines = __GetObjects("spline");
    LaunchLog($"[Import] Splines: {array_length(_splines)}");
    
    var _i = 0;
    repeat (array_length(_splines))
    {
        var _spline = _splines[_i];
        var _record = __GetObject(_spline.points - 8);
        var _recordName = (_record != undefined) ? __ReadEncodedName(_record.name) : "?";
        
        LaunchLog($"[Import]     {_i}: {__ReadString(_spline.name)}, {_spline.pointCount} points, record {_recordName}");
        
        _i++;
    }
    
    var _animations = __GetObjects("animation");
    var _ani5Count = 0;
    var _ani9Count = 0;
    
    var _i = 0;
    repeat (array_length(_animations))
    {
        if (_animations[_i].magic == BACTA_NU20_ANI9)
        {
            _ani9Count++;
        }
        else
        {
            _ani5Count++;
        }
        
        _i++;
    }
    
    LaunchLog($"[Import] Instance animations: {__registry.root.instanceAnimationCount}");
    LaunchLog($"[Import] Animations: {__registry.root.animationCount} slots, {_ani5Count} ANI5, {_ani9Count} ANI9");
    
    var _textureAnimations = __GetObjects("textureAnimation");
    LaunchLog($"[Import] Texture animations: {array_length(_textureAnimations)}");
    
    var _i = 0;
    repeat (array_length(_textureAnimations))
    {
        var _animation = _textureAnimations[_i];
        
        LaunchLog($"[Import]     {_i}: {__ReadString(_animation.name)} / {__ReadString(_animation.programName)}, ids {_animation.idIndex}+{_animation.idCount}, material {_animation.materialIndex}");
        
        _i++;
    }
    
    LaunchLog($"[Import] Portals: {__registry.root.portalCount}, rooms {__registry.root.roomCount}, pools {__registry.root.roomInstanceCount}/{__registry.root.roomPlaneCount}/{__registry.root.portalVertexCount}/{__registry.root.portalIndexCount}");
    LaunchLog($"[Import] Animation end frames: {__registry.root.animationEndFrameCount}");
}
