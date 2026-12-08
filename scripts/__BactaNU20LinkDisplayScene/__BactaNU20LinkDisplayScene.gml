// Feather disable all

/// @self BactaNU20
function __BactaNU20LinkDisplayScene(_model)
{
    var _rootRef = __Ref(__export.root);
    var _scene = __export.displayScene.fields;
    var _instanceCount = array_length(__export.instances);
    
    _scene.scene = _rootRef;
    _scene.materials = __Ref(__export.materialArray);
    
    var _i = 0;
    repeat (array_length(__export.hspecials))
    {
        __export.hspecials[_i].fields.scene = _rootRef;
        _i++;
    }
    
    var _root = __export.root.fields;
    _root.displayScene = __Ref(__export.displayScene);
    _root.clipBounds = __Ref(__export.clipBounds);
    _root.instanceCount = _instanceCount;
    _root.instanceCount2 = _instanceCount;
    
    __export.blocks[$ "BNDS"].header = [[buffer_u32, _model.__nu20[$ "boundsHeader"] ?? 0x80000000], [buffer_s32, _instanceCount]];
}