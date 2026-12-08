// Feather disable all

function AppResourceGetCount(_type)
{
    var _model = BactaModelGet();
    
    if (_model == undefined)
    {
        return 0;
    }
    
    switch (_type)
    {
        case "texture":
            return _model.GetTextureCount();
        case "material":
            return _model.GetMaterialCount();
        case "mesh":
            return _model.GetMeshCount();
        case "bone":
            return _model.GetBoneCount();
        case "locator":
            return _model.GetLocatorCount();
        case "gameModel":
            return _model.GetGameModelCount();
        case "layer":
            return _model.GetLayerCount();
    }
    
    return 0;
}