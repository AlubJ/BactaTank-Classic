// Feather disable all

function AppListIcons(_kind)
{
    static _cache = {  };
    
    var _model = BactaModelGet();
    var _revision = BactaModelGetRevision();
    var _cached = _cache[$ _kind];
    
    if (_cached != undefined && _cached.model == _model && _cached.revision == _revision)
    {
        return _cached.icons;
    }
    
    var _icons = [  ];
    
    switch (_kind)
    {
        case "material":
            var _i = 0;
            repeat (_model.GetMaterialCount())
            {
                array_push(_icons, _model.GetMaterial(_i).IsSkinned() ? "icon.material.skinned" : "icon.material.static");
                _i++;
            }
            
            break;
    }
    
    _cache[$ _kind] = { model: _model, revision: _revision, icons: _icons };
    return _icons;
}