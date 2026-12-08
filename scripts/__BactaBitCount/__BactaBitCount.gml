// Feather disable all

function __BactaBitCount(_value)
{
    var _count = 0;
    
    repeat (8)
    {
        _count += _value & 1;
        _value = _value >> 1;
    }
    
    return _count;
}