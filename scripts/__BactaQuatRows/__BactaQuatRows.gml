// Feather disable all

/// @ignore
function __BactaQuatRows(_q)
{
    var _x = _q[0];
    var _y = _q[1];
    var _z = _q[2];
    var _w = _q[3];
    
    return [
        1 - 2 * (_y * _y + _z * _z), 2 * (_x * _y + _z * _w), 2 * (_x * _z - _y * _w),
        2 * (_x * _y - _z * _w), 1 - 2 * (_x * _x + _z * _z), 2 * (_y * _z + _x * _w),
        2 * (_x * _z + _y * _w), 2 * (_y * _z - _x * _w), 1 - 2 * (_x * _x + _y * _y),
    ];
}