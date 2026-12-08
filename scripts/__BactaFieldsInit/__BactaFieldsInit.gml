// Feather disable all

function __BactaFieldsInit(_struct, _table)
{
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if (_field.type != "ptr" && !(_field[$ "derived"] ?? false))
        {
            var _count = _field[$ "count"] ?? 1;
            var _default = _field[$ "default"] ?? 0;
            
            if (is_array(_default))
            {
                _struct[$ _field.name] = variable_clone(_default);
            }
            else
            {
                _struct[$ _field.name] = (_count == 1) ? _default : array_create(_count, _default);
            }
        }
        
        _i++;
    }
    
    _struct.unknown = {  };
}