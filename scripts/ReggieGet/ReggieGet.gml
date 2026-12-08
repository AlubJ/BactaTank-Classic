// Feather disable all

function ReggieGet(_section, _property)
{
    static _system = __ReggieSystem();
    
    with (_system)
    {
        if (!is_string(_section) || _section == "" || !is_string(_property) || _property == "")
        {
            __ReggieError($"The section or property must be a string and not empty.");
        }
        
        if (!variable_struct_exists(__configDefinitions, _section) || !variable_struct_exists(__configDefinitions[$ _section], _property))
        {
            __ReggieError($"Config has not been defined before setting it.");
        }
        
        return variable_clone(__config[$ _section][$ _property]);
    }
}