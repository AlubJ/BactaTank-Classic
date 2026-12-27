// Feather disable all

/// @self BactaNU20
function __BactaNU20ToModelSkeleton(_model)
{
    var _bones = __GetObjects("bone");
    
    var _i = 0;
    repeat (array_length(_bones))
    {
        var _source = _bones[_i];
        var _bone = new BactaBone();
        
        __CopyFields(_bone, _source, _system.__nu20BoneFields);
        
        _bone.name = __ReadString(_source.name);
        _bone.bindMatrix = __ReadF32Array(__registry.root.bindMatrices + _i * 0x40, 16);
        _bone.inverseBindMatrix = __ReadF32Array(__registry.root.inverseBindMatrices + _i * 0x40, 16);
        
        array_push(_model.__bones, _bone);
        
        _i++;
    }
    
    var _locators = __GetObjects("locator");
    var _locatorCount = array_length(_locators);
    var _map = (__registry.root.locatorMap != 0) ? __ReadBytes(__registry.root.locatorMap, __registry.root.locatorMapCount) : [  ];
    var _used = array_create(_locatorCount, false);
    var _order = [  ];
    
    _i = 0;
    repeat (array_length(_map))
    {
        var _index = _map[_i];
        
        if (_index < _locatorCount && !_used[_index])
        {
            _used[_index] = true;
            array_push(_order, _index);
        }
        else
        {
            __BactaAlert($"Locator map slot {_i} points at {_index} which is out of range or already used.");
        }
        
        _i++;
    }
    
    _i = 0;
    repeat (_locatorCount)
    {
        if (!_used[_i])
        {
            __BactaAlert($"Locator {_i} isn't in the locator map, it's been appended to the end.");
            array_push(_order, _i);
        }
        
        _i++;
    }
    
    _i = 0;
    repeat (array_length(_order))
    {
        var _source = _locators[_order[_i]];
        var _locator = new BactaLocator();
        
        __CopyFields(_locator, _source, _system.__nu20LocatorFields);
        _locator.name = __ReadEncodedName(_source.name);
        
        array_push(_model.__locators, _locator);
        
        _i++;
    }
    
    _model.__overrideBones = (__registry.root.overrideMap != 0) ? __ReadBytes(__registry.root.overrideMap, __registry.root.overrideMapCount) : [  ];
    
    var _groups = __GetObjects("shadowGroup");
    
    _i = 0;
    repeat (array_length(_groups))
    {
        var _source = _groups[_i];
        
        if (_source.bone != 0xFF)
        {
            var _group = new BactaShadowGroup();
            
            __CopyFields(_group, _source, _system.__nu20ShadowGroupFields);
            _group.ellipses = __ReadF32Array(_source.ellipses, _source.ellipseCount * 12);
            _group.cylinders = __ReadF32Array(_source.cylinders, _source.cylinderCount * 16);
            
            array_push(_model.__shadowGroups, _group);
        }
        
        _i++;
    }
}