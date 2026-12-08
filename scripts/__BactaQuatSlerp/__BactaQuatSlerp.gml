// Feather disable all

/// @ignore
function __BactaQuatSlerp(_a, _b, _t)
{
    var _dot = _a[0] * _b[0] + _a[1] * _b[1] + _a[2] * _b[2] + _a[3] * _b[3];
    var _sign = 1;
    
    // Take the short way round
    if (_dot < 0)
    {
        _dot = -_dot;
        _sign = -1;
    }
    
    var _wa = 1 - _t;
    var _wb = _t * _sign;
    
    if (_dot < 0.9995)
    {
        var _theta = arccos(_dot);
        var _sin = sin(_theta);
        
        _wa = sin((1 - _t) * _theta) / _sin;
        _wb = sin(_t * _theta) / _sin * _sign;
    }
    
    var _result = [
        _a[0] * _wa + _b[0] * _wb,
        _a[1] * _wa + _b[1] * _wb,
        _a[2] * _wa + _b[2] * _wb,
        _a[3] * _wa + _b[3] * _wb,
    ];
    
    var _length = sqrt(_result[0] * _result[0] + _result[1] * _result[1] + _result[2] * _result[2] + _result[3] * _result[3]);
    
    _result[0] /= _length;
    _result[1] /= _length;
    _result[2] /= _length;
    _result[3] /= _length;
    
    return _result;
}