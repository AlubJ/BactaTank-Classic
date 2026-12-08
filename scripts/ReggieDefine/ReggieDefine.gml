// Feather disable all

function ReggieDefine(_section, _property, _default)
{
    static _system = __ReggieSystem();
    
    with (_system)
    {
        if (!is_string(_section) || _section == "" || !is_string(_property) || _property == "")
        {
            __ReggieError($"The section or property must be a string and not empty.");
        }
        
        if (!variable_struct_exists(__configDefinitions, _section))
        {
            __configDefinitions[$ _section] = {  };
        }
        
        if (variable_struct_exists(__configDefinitions[$ _section], _property))
        {
            __ReggieWarn($"`{_section}.{_property}` is already defined.");
            return;
        }
        
        __configDefinitions[$ _section][$ _property] = variable_clone(_default);
        __ReggieResolve(_section, _property);
    }
}