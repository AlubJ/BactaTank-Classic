// Feather disable all

function UIIconToggle(_id, _icon, _tooltip, _value)
{
    var _clicked = UIIconButton(_id, _icon, _tooltip, _value ? 0 : 1);
    
    return _clicked ? !_value : _value;
}