// Feather disable all

function __GXDefinesToString(_defines)
{
    if (_defines == undefined)
    {
        return "";
    }
    
    var _names = struct_get_names(_defines);
    array_sort(_names, true);
    
    var _result = "";
    
    var _i = 0;
    repeat (array_length(_names))
    {
        var _name = _names[_i];
        var _value = _defines[$ _name];
        
        if (is_bool(_value))
        {
            if (_value)
            {
                _result += $"{_name};";
            }
        }
        else
        {
            _result += $"{_name}={_value};";
        }
        
        ++_i;
    }
    
    return _result;
}