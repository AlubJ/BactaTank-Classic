// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseDisplayScene(_offset)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    var _scene = __RegisterFields("displayScene", _offset, 0x90, _system.__nu20DisplaySceneFields);
    
    var _instanceCount = __registry.root.instanceCount;
    var _clipCount = _scene.clipObjectCount;
    
    // Runtime and per-instance arrays
    __RegisterData("fadeRanges", _scene.fadeRanges, _instanceCount * 8);
    __RegisterData("clipBounds", _scene.clipBounds, _instanceCount * 0x20);
    __RegisterData("visibilityFlags", _scene.visibilityFlags, _instanceCount);
    __RegisterData("clipCounts", _scene.clipCounts, _clipCount * 2);
    __RegisterData("clipRuntime", _scene.clipRuntime, _clipCount * 2);
    __RegisterData("lodRanges", _scene.lodRanges, _clipCount * 4);
    __RegisterData("farClipRanges", _scene.farClipRanges, _clipCount * 4);
    __RegisterData("materialUsed0", _scene.materialUsed0, __GetMaterialUsedSize(_scene.materialCount));
    __RegisterData("materialUsed1", _scene.materialUsed1, __GetMaterialUsedSize(_scene.materialCount));
    __RegisterData("localRenderState", _scene.localRenderState, 0x260);
    
    // Structs
    var _items = __ParseStructArray("displayItem", _scene.items, _scene.itemCount, 0x10, _system.__nu20DisplayItemFields);
    var _clipObjects = __ParseStructArray("clipObject", _scene.clipObjects, _clipCount, 0x0C, _system.__nu20ClipObjectFields);
    var _specials = __ParseStructArray("displaySpecial", _scene.specials, _scene.specialCount, 0xD0, _system.__nu20DisplaySpecialFields);
    __ParseStructArray("sortPriority", _scene.sortPriorities, _scene.sortPriorityCount, 0x24, _system.__nu20SortPriorityFields);
    
    __ParsePointerArray("displayListArray", _scene.displayLists, _scene.materialCount, __RegisterDisplayList);
    __ParseMaterialAnimations(_scene.materialAnimations);
    
    var _i = 0;
    repeat (array_length(_items))
    {
        var _item = _items[_i];
        
        if (_item.next != 0 && !__IsGarbage(_item.next))
        {
            switch (_item.itemType)
            {
                case 0x83:
                {
                    __RegisterFields("matrix", _item.next, 0x40, _system.__nu20MatrixFields);
                    break;
                }
                case 0xB0:
                {
                    __RegisterFields("lightmapPacket", _item.next, 0x24, [  ]);
                    break;
                }
            }
        }
        
        _i++;
    }
    
    // Clip object index arrays
    _i = 0;
    repeat (array_length(_clipObjects))
    {
        var _clipObject = _clipObjects[_i];
        
        __RegisterData("clipMaterials", _clipObject.materials, _clipObject.count * 4);
        __RegisterData("clipItems", _clipObject.items, _clipObject.count * 4);
        
        _i++;
    }
    
    // Display special LOD lists
    _i = 0;
    repeat (array_length(_specials))
    {
        __RegisterLodList(_specials[_i].lodRanges);
        _i++;
    }
}