// Feather disable all

function ReggieSet(_section, _property, _value)
{
    static _system = __ReggieSystem();
    
    with (_system)
    {
        if (!is_string(_section) || _section == "" || !is_string(_property) || _property == "")
        {
            __ReggieError($"The section or property must be a string and not empty.");
        }
        
        if (__configDefinitions[$ _section] == undefined || __configDefinitions[$ _section][$ _property] == undefined)
        {
            __ReggieError($"Config has not been defined before setting it.");
        }
        
        if (typeof(_value) != typeof(__configDefinitions[$ _section][$ _property]))
        {
            __ReggieTrace($"Type of value does not match the default.");
            //return false;
        }
        
        __config[$ _section][$ _property] = variable_clone(_value);
    }
}