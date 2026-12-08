// Feather disable all

function BactaLocatorDeserialize(_data)
{
    static _system = __BactaSystem();
    
    __BactaJsonCheckHeader(_data, BACTA_LOCATOR_MAGIC, BACTA_LOCATOR_VERSION, "locator");
    
    var _locator = new BactaLocator();
    __BactaFieldsDeserialize(_locator, _data[$ "fields"], _system.__nu20LocatorFields, "The locator");
    
    var _name = _data[$ "name"] ?? "";
    var _boneName = _data[$ "boneName"] ?? "";
    
    _locator.name = is_string(_name) ? _name : "";
    
    return { locator: _locator, boneName: is_string(_boneName) ? _boneName : "" };
}