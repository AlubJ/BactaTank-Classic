function AppLocatorsLoad(_path)
{
    var _model = BactaModelGet();
    var _count = _model.GetBoneCount();
    
    if (_count == 0)
    {
        UIMessage("Couldn't load locators", "This model has no bones to attach locators to.");
        return undefined;
    }
    
    var _entries = undefined;
    
    try
    {
        _entries = BactaLocatorsLoad(_path);
    }
    catch (_e)
    {
        UIMessage("Couldn't load locators", _e.message);
        return undefined;
    }
    
    var _lookup = {  };
    
    var _i = 0;
    repeat (_count)
    {
        var _name = _model.GetBone(_i).name;
        
        if (_name != "" && !struct_exists(_lookup, _name))
        {
            _lookup[$ _name] = _i;
        }
        
        _i++;
    }
    
    var _locators = [  ];
    var _missing = 0;
    
    _i = 0;
    repeat (array_length(_entries))
    {
        var _locator = _entries[_i].locator;
        var _bone = (_entries[_i].boneName != "") ? _lookup[$ _entries[_i].boneName] : undefined;
        
        if (_bone == undefined)
        {
            if (_locator.bone < _count)
            {
                _bone = _locator.bone;
            }
            else
            {
                _bone = -1;
                _missing++;
            }
        }
        
        _locator.bone = _bone;
        _locator.path = _path;
        array_push(_locators, _locator);
        
        _i++;
    }
    
    if (_missing > 0)
    {
        UIMessage("Missing bones", $"{_missing} locator(s) were attached to bones this model doesn't have, they've been set to -1 instead.");
    }
    
    return _locators;
}