// Feather disable all

function AppResourceGetPath(_type, _index)
{
    var _model = BactaModelGet();
    
    if (_model == undefined)
    {
        return "";
    }
    
    var _resource = undefined;
    
    switch (_type)
    {
        case "texture":
            _resource = _model.GetTexture(_index);
            break;
        case "material":
            _resource = _model.GetMaterial(_index);
            break;
        case "mesh":
            _resource = _model.GetMesh(_index);
            break;
        case "locator":
            _resource = _model.GetLocator(_index);
            break;
    }
    
    if (_resource == undefined || !file_exists(_resource.path))
    {
        return "";
    }
    else
    {
        return _resource.path;
    }
}