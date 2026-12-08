// Feather disable all

function __ReggieResolve(_section, _property)
{
    static _system = __ReggieSystem();
    
    with (_system)
    {
        var _default = __configDefinitions[$ _section][$ _property];
        var _value = _default;
        var _rawSection = __raw[$ _section];
        
        if (is_struct(_rawSection) && variable_struct_exists(_rawSection, _property))
        {
            if (typeof(_rawSection[$ _property]) == typeof(_default))
            {
                _value = _rawSection[$ _property];
            }
        }
        
        if (!variable_struct_exists(__config, _section))
        {
            __config[$ _section] = {  };
        }
        
        __config[$ _section][$ _property] = variable_clone(_value);
    }
}