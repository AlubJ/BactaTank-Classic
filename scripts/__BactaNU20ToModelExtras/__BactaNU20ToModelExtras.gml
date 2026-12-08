// Feather disable all

/// @self BactaNU20
function __BactaNU20ToModelExtras(_model)
{
    var _root = { unknown: {  } };
    __CopyFields(_root, __registry.root, [  ]);
    
    var _scene = { unknown: {  } };
    var _sceneFields = __GetObject(__registry.root.displayScene);
    
    if (_sceneFields != undefined)
    {
        __CopyFields(_scene, _sceneFields, [  ]);
    }
    
    var _pools = __GetObjects("hspecialPool");
    var _locators = __GetObjects("locator");
    
    var _boundsHeader = 0x80000000;
    
    if (__registry.root.clipBounds != 0 && !__IsGarbage(__registry.root.clipBounds))
    {
        buffer_jump(__file.nu20Buffer, __registry.root.clipBounds - 8);
        _boundsHeader = buffer_read(__file.nu20Buffer, buffer_u32);
        buffer_jump(__file.nu20Buffer, 0);
    }
    
    var _saliHeader = [0, 2];
    var _raw = __GetObject(__registry.root.unknown1E8);
    
    if (_raw != undefined && (_raw[$ "ptr_00C"] ?? 0) != 0 && !__IsGarbage(_raw.ptr_00C))
    {
        buffer_jump(__file.nu20Buffer, _raw.ptr_00C + 8);
        _saliHeader = [buffer_read(__file.nu20Buffer, buffer_u32), buffer_read(__file.nu20Buffer, buffer_u32)];
        buffer_jump(__file.nu20Buffer, 0);
    }
    
    _model.__bounds = {
        unknown1A0: __registry.root.unknown1A0,
        sphereRadius: __registry.root.sphereRadius,
        sphereYOffset: __registry.root.sphereYOffset,
        boundsMin: variable_clone(__registry.root.boundsMin),
        boundsMax: variable_clone(__registry.root.boundsMax),
        cylinderYOffset: __registry.root.cylinderYOffset,
        cylinderHeight: __registry.root.cylinderHeight,
        cylinderRadius: __registry.root.cylinderRadius
    };
    
    _model.__nu20 = {
        root: _root.unknown,
        rootGarbage: __registry.root.unknown164,
        displayScene: _scene.unknown,
        displaySceneFlags: (_sceneFields != undefined) ? _sceneFields.flags : 0x4000,
        hspecialPoolGarbage: (array_length(_pools) > 0) ? _pools[0].garbageTarget : 0,
        locatorNameBase: (array_length(_locators) > 0) ? (_locators[0].name & ~0xFFFF) : 0,
        dyno: (__registry.root.dyno != 0) ? __ReadBytes(__registry.root.dyno, 0x70) : undefined,
        unknown1E8: variable_clone(__GetObject(__registry.root.unknown1E8)),
        boundsHeader: _boundsHeader,
        saliHeader: _saliHeader,
        displaySceneName: (_sceneFields != undefined) ? __ReadString(_sceneFields.name) : "",
        specialName: __ReadSpecialName(),
    };
}