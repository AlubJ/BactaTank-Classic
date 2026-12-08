function AppValuesChanged(_target, _values)
{
    var _names = struct_get_names(_values);
    
    var _i = 0;
    repeat (array_length(_names))
    {
        var _current = _target[$ _names[_i]];
        var _value = _values[$ _names[_i]];
        
        if (is_array(_current) ? !array_equals(_current, _value) : (_current != _value))
        {
            return true;
        }
        
        _i++;
    }
    
    return false;
}