// Feather disable all

function __BactaFieldsBlank(_table)
{
    var _out = {  };
    
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        var _count = _field[$ "count"] ?? 1;
        var _default = (_field.type == "ptr") ? 0 : (_field[$ "default"] ?? 0);
        
        if (is_array(_default))
        {
            _out[$ _field.name] = variable_clone(_default);
        }
        else
        {
            _out[$ _field.name] = (_count == 1) ? _default : array_create(_count, _default);
        }
        
        _i++;
    }
    
    return _out;
}