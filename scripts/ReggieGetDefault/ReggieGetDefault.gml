// Feather disable all

function ReggieGetDefault(_section, _property)
{
    static _system = __ReggieSystem();
    
    var _definitions = _system.__configDefinitions[$ _section];
    
    return (_definitions != undefined) ? variable_clone(_definitions[$ _property]) : undefined;
}