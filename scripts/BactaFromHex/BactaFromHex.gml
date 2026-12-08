// Feather disable all

function BactaFromHex(_string)
{
    _string = string_upper(_string);
    
    if (string_copy(_string, 1, 2) == "0X")
    {
        _string = string_delete(_string, 1, 2);
    }
    
    var _value = 0;
    
    var _i = 1;
    repeat (string_length(_string))
    {
        var _char = ord(string_char_at(_string, _i));
        var _digit = (_char >= 65) ? _char - 55 : _char - 48;
        
        _value = (_value << 4) | _digit;
        _i++;
    }
    
    return _value;
}