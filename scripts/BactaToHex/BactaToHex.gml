// Feather disable all

function BactaToHex(_value, _digits = 1)
{
    static _chars = "0123456789ABCDEF";
    
    var _out = "";
    
    repeat (16)
    {
        _out = string_char_at(_chars, (_value & 15) + 1) + _out;
        _value = _value >> 4;
        
        if (_value == 0)
        {
            break;
        }
    }
    
    if (string_length(_out) < _digits)
    {
        _out = string_repeat("0", _digits - string_length(_out)) + _out;
    }
    
    return _out;
}