// Feather disable all

function __BactaFieldsSerialize(_source, _table)
{
    var _fields = {  };
    
    var _i = 0;
    repeat (array_length(_table))
    {
        var _field = _table[_i];
        
        if (_field.type != "ptr" && !(_field[$ "derived"] ?? false))
        {
            _fields[$ _field.name] = variable_clone(_source[$ _field.name]);
        }
        
        _i++;
    }
    
    return _fields;
}