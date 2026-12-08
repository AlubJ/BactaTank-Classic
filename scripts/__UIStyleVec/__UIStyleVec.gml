// Feather disable all

function __UIStyleVec(_name, _default)
{
    static _system = __UISystem();
    
    if (_system.__currentTheme != undefined)
    {
        var _value = _system.__themes[$ _system.__currentTheme][$ _name];
        
        if (is_array(_value))
        {
            return _value;
        }
    }
    
    return _default;
}