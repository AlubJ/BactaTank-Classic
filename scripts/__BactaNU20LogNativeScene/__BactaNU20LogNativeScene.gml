// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogNativeScene()
{
    var _scene = __GetObject(__registry.root.nativeScene);
    
    if (_scene == undefined)
    {
        return;
    }
    
    LaunchLog($"[Import] Native scene: {_scene.vertexBufferCount} vertex buffers, {_scene.indexBufferCount} index buffers, {_scene.geometryCount} meshes, {_scene.faceOnCount} face-ons");
    
    var _geometries = __GetObjects("geometry");
    
    var _i = 0;
    repeat (array_length(_geometries))
    {
        var _geometry = _geometries[_i];
        
        LaunchLog($"[Import]     {_i}: {_geometry.triangleCount} triangles, stride {_geometry.vertexStride}, {_geometry.vertexCount} vertices, {_geometry.dynamicBufferCount} dynamic buffers");
        
        _i++;
    }
}
