// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseNativeScene(_offset)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    var _native = __RegisterFields("nativeScene", _offset, 0x20, _system.__nu20NativeSceneFields);
    
    // Runtime handles in VBIB
    __Register("vertexBufferSlots", _native.vertexBufferSlots, _native.vertexBufferCount * 4, undefined);
    __Register("indexBufferSlots", _native.indexBufferSlots, _native.indexBufferCount * 4, undefined);
    
    __ParsePointerArray("geometryArray", _native.geometries, _native.geometryCount, __RegisterGeometry);
    
    var _nextLod = __registry.root[$ "nextLod"] ?? 0;
    
    if (_native.faceOns != 0 && _native.faceOns == _nextLod)
    {
        LaunchLog($"[Import] Native scene faceOns is the LOD link ({_native.faceOnCount}), skipping face-ons");
    }
    else
    {
        __ParsePointerArray("faceOnArray", _native.faceOns, _native.faceOnCount, __RegisterFaceOn);
    }
}