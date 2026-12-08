// Feather disable all

function AppLocatorLoad(_path)
{
    var _model = BactaModelGet();
    var _count = _model.GetBoneCount();
    
    if (_count == 0)
    {
        UIMessage("Couldn't load locator", "This model has no bones to attach locators to.");
        return undefined;
    }
    
    var _entry = undefined;
    
    try
    {
        _entry = BactaLocatorLoad(_path);
    }
    catch (_e)
    {
        UIMessage("Couldn't load locator", __BactaFormatError(_e));
        return undefined;
    }
    
    var _locator = _entry.locator;
    var _bone = -1;
    
    if (_entry.boneName != "")
    {
        var _i = 0;
        repeat (_count)
        {
            if (_model.GetBone(_i).name == _entry.boneName)
            {
                _bone = _i;
                break;
            }
            
            _i++;
        }
    }
    
    if (_bone < 0)
    {
        if (_locator.bone >= 0 && _locator.bone < _count)
        {
            _bone = _locator.bone;
        }
        else
        {
            UIMessage("Missing bone", $"{StashFilenameName(_path)} is attached to a bone that doesn't exist. It's been set to -1 instead.");
        }
    }
    
    _locator.bone = _bone;
    _locator.path = _path;
    
    return _locator;
}