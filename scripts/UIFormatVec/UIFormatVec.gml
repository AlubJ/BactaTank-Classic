// Feather disable all

function UIFormatVec(_vec, _decimals = 3)
{
    var _text = "";
    
    var _i = 0;
    repeat (array_length(_vec))
    {
        _text += ((_i > 0) ? ", " : "") + string_format(_vec[_i], 0, _decimals);
        _i++;
    }
    
    return _text;
}