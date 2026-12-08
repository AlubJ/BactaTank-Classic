// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20LogLocators()
{
    var _locators = __GetObjects("locator");
    
    LaunchLog($"[Import] Locators: {array_length(_locators)}");
    
    var _i = 0;
    repeat (array_length(_locators))
    {
        var _locator = _locators[_i];
        
        LaunchLog($"[Import]     {_i}: {__ReadEncodedName(_locator.name)}, bone {_locator.bone}, raw 0x{BactaToHex(_locator.name & 0xFFFFFFFF)}");
        
        _i++;
    }
}
