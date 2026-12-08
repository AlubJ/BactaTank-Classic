// Feather disable all

/// @ignore
function __CalicoFrustumPlanes(_m)
{
    var _planes = array_create(24, 0);
    var _rows = [ [ 3, 1, 0 ], [ 3, -1, 0 ], [ 3, 1, 1 ], [ 3, -1, 1 ], [ 3, 1, 2 ], [ 3, -1, 2 ] ];
    
    var _p = 0;
    repeat (6)
    {
        var _sign = _rows[_p][1];
        var _column = _rows[_p][2];
        
        var _i = 0;
        repeat (4)
        {
            _planes[_p * 4 + _i] = _m[_i * 4 + 3] + _sign * _m[_i * 4 + _column];
            _i++;
        }
        
        _p++;
    }
    
    return _planes;
}