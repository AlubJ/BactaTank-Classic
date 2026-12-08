// Feather disable all

/// @self BactaNU20
function __BactaNU20ToModelHSpecial(_model, _layerIndex, _bone, _offset, _skinned, _blend)
{
    var _hspecial = __GetObject(_offset);
    var _special = (_hspecial != undefined) ? __GetObject(_hspecial.displaySpecial) : undefined;
    var _clipObject = (_special != undefined) ? __GetObject(_special.clipObject) : undefined;
    
    if (_clipObject == undefined)
    {
        return;
    }
    
    var _scene = __GetObject(__registry.root.displayScene);
    
    buffer_jump(__file.nu20Buffer, _scene.visibilityFlags + _special.boundsIndex);
    var _flags = buffer_read(__file.nu20Buffer, buffer_u8);
    buffer_jump(__file.nu20Buffer, 0);
    
    var _materials = __ReadS32Array(_clipObject.materials, _clipObject.count);
    var _items = __ReadS32Array(_clipObject.items, _clipObject.count);
    var _lookup = __data.meshLookup;
    var _gameModel = new BactaGameModel();
    
    var _i = _clipObject.count - 1;
    repeat (_clipObject.count)
    {
        var _item = __GetObject(_scene.items + _items[_i] * 0x10);
        
        if (_item != undefined && _item.itemType == 0x82)
        {
            var _index = _lookup[$ string(_item.next)];
            
            if (_index != undefined)
            {
                array_push(_gameModel.entries, new BactaGameModelEntry(_index, _materials[_i]));
            }
        }
        
        _i--;
    }
    
    if (array_length(_gameModel.entries) == 0)
    {
        return;
    }
    
    var _layerName = _model.__layers[_layerIndex].name;
    var _name = (_layerName != "") ? _layerName : $"Layer {_layerIndex}";
    
    _name += _skinned ? " Skinned" : " Static";
    
    if (_blend)
    {
        _name += " Blend";
    }
    
    if (!_skinned && _bone >= 0)
    {
        var _boneObject = _model.GetBone(_bone);
        var _boneName = (_boneObject != undefined && _boneObject.name != "") ? _boneObject.name : $"Bone {_bone}";
        
        _name += $" ({_boneName})";
    }
    
    _gameModel.name = _name;
    array_push(_model.__gameModels, _gameModel);
    
    var _index = array_length(_model.__gameModels) - 1;
    
    if (_model.IsGameModelBlended(_index) != _blend)
    {
        LaunchLog($"[Import] {_name} is in a {_blend ? "blend" : "normal"} slot but would export to a {_blend ? "normal" : "blend"} one");
    }
    
    array_push(_model.__layers[_layerIndex].placements, new BactaLayerPlacement(_index, _skinned, _bone, _flags));
}