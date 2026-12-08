// Feather disable all

/// @ignore
function __BactaEulerQuat(_x, _y, _z)
{
    var _cx = cos(_x * 0.5);
    var _sx = sin(_x * 0.5);
    var _cy = cos(_y * 0.5);
    var _sy = sin(_y * 0.5);
    var _cz = cos(_z * 0.5);
    var _sz = sin(_z * 0.5);
    
    return [
        _sx * _cy * _cz - _cx * _sy * _sz,
        _cx * _sy * _cz + _sx * _cy * _sz,
        _cx * _cy * _sz - _sx * _sy * _cz,
        _cx * _cy * _cz + _sx * _sy * _sz,
    ];
}