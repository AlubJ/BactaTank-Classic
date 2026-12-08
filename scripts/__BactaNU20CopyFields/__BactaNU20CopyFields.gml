// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20CopyFields(_target, _source, _table)
{
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if (_field.type != "ptr" && !(_field[$ "derived"] ?? false))
        {
            _target[$ _field.name] = variable_clone(_source[$ _field.name]);
        }
        
        _i++;
    }
    
    var _names = struct_get_names(_source);
    
    _i = 0;
    repeat (array_length(_names))
    {
        var _name = _names[_i];
        var _prefix = string_copy(_name, 1, 4);
        
        if (_prefix == "unk_")
        {
            _target.unknown[$ _name] = variable_clone(_source[$ _name]);
        }
        else if (_prefix == "ptr_")
        {
            var _value = _source[$ _name];
            
            if (_value != 0 && !__IsGarbage(_value))
            {
                __BactaAlert($"Unmapped pointer {_name} at {_value}.");
                _value = 0;
            }
            
            _target.unknown[$ _name] = _value;
        }
        
        _i++;
    }
}
