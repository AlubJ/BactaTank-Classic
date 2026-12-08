// Feather disable all

/// @ignore
function __BactaEulerRows(_x, _y, _z)
{
    var _cx = cos(_x);
    var _sx = sin(_x);
    var _cy = cos(_y);
    var _sy = sin(_y);
    var _cz = cos(_z);
    var _sz = sin(_z);
    
    return [
        _cz * _cy, _sz * _cy, -_sy,
        _cz * _sy * _sx - _sz * _cx, _sz * _sy * _sx + _cz * _cx, _cy * _sx,
        _cz * _sy * _cx + _sz * _sx, _sz * _sy * _cx - _cz * _sx, _cy * _cx,
    ];
}