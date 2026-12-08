// Feather disable all

function __StringToHex(_decimal, _length = 2, _toUppercase = true)
{
	var _return = "";
	var _digits = (_toUppercase ? "0123456789ABCDEF" : "0123456789abcdef");
    
    while (_length-- || _decimal)
    {
        _return = string_char_at(_digits, (_decimal & $F) + 1) + _return;
        _decimal = _decimal >> 4;
    }
    
	return _return;
}