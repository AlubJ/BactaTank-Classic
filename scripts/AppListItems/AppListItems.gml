function AppListItems(_kind)
{
    static _cache = {  };
    
    var _model = BactaModelGet();
    var _revision = BactaModelGetRevision();
    var _cached = _cache[$ _kind];
    
    if (_cached != undefined && _cached.model == _model && _cached.revision == _revision)
    {
        return _cached.items;
    }
    
    var _items = [  ];
    
    switch (_kind)
    {
        case "texture":
            var _i = 0;
            repeat (_model.GetTextureCount())
            {
                var _name = _model.GetTexture(_i).name;
                array_push(_items, $"{_i}: " + ((_name != "") ? _name : $"Texture"));
                _i++;
            }
            
            break;
        case "material":
            var _i = 0;
            repeat (_model.GetMaterialCount())
            {
                var _name = _model.GetMaterial(_i).name;
                array_push(_items, $"{_i}: " + ((_name != "") ? _name : $"Material"));
                _i++;
            }
            
            break;
        case "bone":
            var _i = 0;
            repeat (_model.GetBoneCount())
            {
                var _name = _model.GetBone(_i).name;
                array_push(_items, $"{_i}: " + ((_name != "") ? _name : $"Bone"));
                _i++;
            }
            
            break;
        case "mesh":
            var _i = 0;
            repeat (_model.GetMeshCount())
            {
                var _name = _model.GetMesh(_i).name;
                array_push(_items, $"{_i}: " + ((_name != "") ? _name : "Mesh"));
                _i++;
            }
            
            break;
        case "gameModel":
            var _i = 0;
            repeat (_model.GetGameModelCount())
            {
                var _name = _model.GetGameModel(_i).name;
                array_push(_items, $"{_i}: " + ((_name != "") ? _name : $"Game Model"));
                _i++;
            }
            
            break;
        case "layer":
            var _i = 0;
            repeat (_model.GetLayerCount())
            {
                var _name = _model.GetLayer(_i).name;
                array_push(_items, $"{_i}: " + ((_name != "") ? _name : "None"));
                _i++;
            }
            
            break;
        case "locator":
            var _i = 0;
            repeat (_model.GetLocatorCount())
            {
                var _name = _model.GetLocator(_i).name;
                array_push(_items, $"{_i}: " + ((_name != "") ? _name : $"Locator"));
                _i++;
            }
            
            break;
    }
    
    _cache[$ _kind] = { model: _model, revision: _revision, items: _items };
    return _items;
}