// Feather disable all

function __BactaReadValues(_value, _count, _what)
{
    if (!is_array(_value) || (_count >= 0 && array_length(_value) != _count))
    {
        __BactaFail((_count >= 0) ? $"{_what} should be an array of {_count} reals." : $"{_what} should be an array of reals.");
    }
    
    var _i = 0;
    repeat (array_length(_value))
    {
        if (!is_numeric(_value[_i]))
        {
            __BactaFail((_count >= 0) ? $"{_what} should be an array of {_count} reals." : $"{_what} should be an array of reals.");
        }
        
        _i++;
    }
    
    return variable_clone(_value);
}