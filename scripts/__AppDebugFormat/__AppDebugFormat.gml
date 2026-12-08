/// @ignore
function __AppDebugFormat(_key, _value)
{
    if (is_undefined(_value))
    {
        return "-";
    }
    
    if (is_bool(_value))
    {
        return _value ? "true" : "false";
    }
    
    if (is_array(_value))
    {
        return $"[{array_length(_value)}]";
    }
    
    if (!is_numeric(_value))
    {
        return string(_value);
    }
    
    if (string_pos("bytes", string_lower(_key)) > 0)
    {
        return __AppDebugBytes(_value);
    }
    
    if (frac(_value) != 0)
    {
        return string_format(_value, 0, 3);
    }
    
    return string(_value);
}