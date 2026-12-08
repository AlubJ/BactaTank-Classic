// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20FieldsFromEntity(_entity, _table)
{
    var _out = __BactaFieldsBlank(_table);
    
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if (_field.type != "ptr" && !(_field[$ "derived"] ?? false) && variable_struct_exists(_entity, _field.name))
        {
            _out[$ _field.name] = variable_clone(_entity[$ _field.name]);
        }
        
        _i++;
    }
    
    var _unknown = _entity[$ "unknown"];
    
    if (is_struct(_unknown))
    {
        var _names = struct_get_names(_unknown);
        
        _i = 0;
        repeat (array_length(_names))
        {
            _out[$ _names[_i]] = variable_clone(_unknown[$ _names[_i]]);
            _i++;
        }
    }
    
    return _out;
}
