function AppMaterialLoad(_path)
{
    var _material = undefined;
    
    try
    {
        _material = BactaMaterialLoad(_path);
    }
    catch (_e)
    {
        UIMessage("Couldn't load material", _e.message);
        return undefined;
    }
    
    _material.path = _path;
    
    var _cleared = _material.ValidateTextureRefs(BactaModelGet().GetTextureCount());
    
    if (_cleared > 0)
    {
        UIMessage("Missing textures", $"{_cleared} texture slot(s) in this material point to textures this model doesn't have, so they've been cleared.");
    }
    
    return _material;
}