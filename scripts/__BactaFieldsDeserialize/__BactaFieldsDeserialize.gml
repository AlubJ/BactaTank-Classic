// Feather disable all

function __BactaFieldsDeserialize(_target, _fields, _table, _what)
{
    if (!is_struct(_fields))
    {
        __BactaFail($"{_what} has no fields.");
    }
    
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if (_field.type != "ptr" && !(_field[$ "derived"] ?? false) && struct_exists(_fields, _field.name))
        {
            var _value = _fields[$ _field.name];
            var _count = _field[$ "count"] ?? 1;
            
            if (_count == 1)
            {
                if (!is_numeric(_value))
                {
                    __BactaFail($"{_what} field {_field.name} should be a real.");
                }
                
                _target[$ _field.name] = _value;
            }
            else
            {
                _target[$ _field.name] = __BactaReadValues(_value, _count, $"{_what} field {_field.name}");
            }
        }
        
        _i++;
    }
}