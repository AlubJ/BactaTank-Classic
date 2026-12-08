// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20AllBits(_count)
{
    var _words = array_create(max((_count + 31) div 32, 1), 0);
    
    var _i = 0;
    repeat (array_length(_words))
    {
        var _bits = clamp(_count - _i * 32, 0, 32);
        _words[_i] = (_bits == 32) ? 0xFFFFFFFF : ((1 << _bits) - 1);
        _i++;
    }
    
    return _words;
}
