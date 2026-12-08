// Feather disable all

/// @ignore
function __BactaMatrix3Multiply(_a, _b)
{
    var _out = array_create(9, 0);
    
    var _r = 0;
    repeat (3)
    {
        var _c = 0;
        repeat (3)
        {
            _out[_r * 3 + _c] = _a[_r * 3] * _b[_c] + _a[_r * 3 + 1] * _b[3 + _c] + _a[_r * 3 + 2] * _b[6 + _c];
            _c++;
        }
        
        _r++;
    }
    
    return _out;
}