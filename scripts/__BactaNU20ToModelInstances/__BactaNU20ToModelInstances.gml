// Feather disable all

function __BactaNU20ToModelInstances(_model)
{
    var _scene = __GetObject(__registry.root.displayScene);
    
    if (_scene == undefined)
    {
        return;
    }
    
    var _lookup = __data.meshLookup;
    var _clipCount = _scene.clipObjectCount;
    
    var _names = array_create(_clipCount, "");
    var _specialMatrices = array_create(_clipCount, undefined);
    
    var _s = 0;
    repeat (_scene.specialCount)
    {
        var _special = __GetObject(_scene.specials + _s * 0xD0);
        
        if (_special != undefined && _special.clipObject != 0)
        {
            var _clip = (_special.clipObject - _scene.clipObjects) div 0x0C;
            
            if (_clip >= 0 && _clip < _clipCount)
            {
                _names[_clip] = __ReadString(_special.name);
                _specialMatrices[_clip] = _special.instanceMatrix;
            }
        }
        
        _s++;
    }
    
    var _c = 0;
    repeat (_clipCount)
    {
        var _clipObject = __GetObject(_scene.clipObjects + _c * 0x0C);
        
        if (_clipObject != undefined && _clipObject.count > 0)
        {
            var _materials = __ReadS32Array(_clipObject.materials, _clipObject.count);
            var _items = __ReadS32Array(_clipObject.items, _clipObject.count);
            var _gameModel = new BactaGameModel();
            var _matrix = undefined;
            
            var _i = 0;
            repeat (_clipObject.count)
            {
                var _item = __GetObject(_scene.items + _items[_i] * 0x10);
                
                if (_item != undefined && _item.itemType == 0x82)
                {
                    var _mesh = _lookup[$ string(_item.next)];
                    
                    if (_mesh != undefined)
                    {
                        array_push(_gameModel.entries, new BactaGameModelEntry(_mesh, _materials[_i]));
                    }
                    
                    if (_matrix == undefined && _items[_i] > 0)
                    {
                        var _matrixItem = __GetObject(_scene.items + (_items[_i] - 1) * 0x10);
                        
                        if (_matrixItem != undefined && _matrixItem.itemType == 0x83)
                        {
                            var _source = __GetObject(_matrixItem.next);
                            
                            if (_source != undefined)
                            {
                                _matrix = variable_clone(_source.matrix);
                            }
                        }
                    }
                }
                
                _i++;
            }
            
            if (array_length(_gameModel.entries) > 0)
            {
                var _special = (_specialMatrices[_c] != undefined);
                
                _gameModel.name = (_names[_c] != "") ? _names[_c] : $"Instance {_c}";
                array_push(_model.__gameModels, _gameModel);
                
                var _instance = new BactaSceneInstance();
                _instance.name = _gameModel.name;
                _instance.gameModel = array_length(_model.__gameModels) - 1;
                _instance.special = _special;
                
                if (_matrix != undefined)
                {
                    _instance.matrix = _matrix;
                }
                else if (_special)
                {
                    _instance.matrix = variable_clone(_specialMatrices[_c]);
                }
                
                array_push(_model.__instances, _instance);
            }
        }
        
        _c++;
    }
    
    __BactaTrace($"[Convert] {array_length(_model.__instances)} scene instances from {_clipCount} clip objects");
}