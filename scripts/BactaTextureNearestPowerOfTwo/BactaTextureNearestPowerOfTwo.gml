// Feather disable all

function BactaTextureNearestPowerOfTwo(_value)
{
    if (_value <= 4)
    {
        return 4;
    }
    
    var _lower = power(2, floor(log2(_value)));
    
    if (_lower * 2 <= _value)
    {
        _lower *= 2;
    }
    
    var _upper = _lower * 2;
    
    return min(((_value - _lower) < (_upper - _value)) ? _lower : _upper, 4096);
}