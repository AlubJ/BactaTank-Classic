// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseCharacter()
{
    __RegisterData("textureIds", __registry.root.textureIds, __registry.root.textureCount * 4);
    __RegisterData("dyno", __registry.root.dyno, 0x70);
    
    if (__registry.root.unknown1E8 != 0 && !__IsGarbage(__registry.root.unknown1E8))
    {
        __RegisterFields("unknown1E8", __registry.root.unknown1E8, 0x20, [  ]);
    }
    
    var _boneCount = __registry.root.boneCount;
    
    if (_boneCount <= 0)
    {
        return;
    }
    
    __ParseStructArray("bone", __registry.root.bones, _boneCount, 0x60, _system.__nu20BoneFields);
    __RegisterData("bindMatrices", __registry.root.bindMatrices, _boneCount * 0x40);
    __RegisterData("inverseBindMatrices", __registry.root.inverseBindMatrices, _boneCount * 0x40);
    __RegisterData("overrideMap", __registry.root.overrideMap, __registry.root.overrideMapCount);
    
    __ParseStructArray("locator", __registry.root.locators, __registry.root.locatorCount, 0x50, _system.__nu20LocatorFields);
    __RegisterData("locatorMap", __registry.root.locatorMap, __registry.root.locatorMapCount);
    
    var _layers = __ParseStructArray("layer", __registry.root.layers, __registry.root.layerCount, 0x14, _system.__nu20LayerFields);
    
    var _i = 0;
    repeat (array_length(_layers))
    {
        var _layer = _layers[_i];
        
        __ParseHSpecialArray(_layer.static, _boneCount);
        __ParseHSpecialArray(_layer.staticBlend, _boneCount);
        __RegisterHSpecial(_layer.skinned);
        __RegisterHSpecial(_layer.skinnedBlend);
        
        _i++;
    }
    
    __ParseHSpecialPool(_boneCount, __registry.root.layerCount);
    __ParseShadowGroups(__registry.root.shadowGroups);
}