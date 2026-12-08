// Feather disable all

function BactaMatrixCompose(_translation, _rotation, _scale)
{
    var _cx = dcos(_rotation[0]);
    var _sx = dsin(_rotation[0]);
    var _cy = dcos(_rotation[1]);
    var _sy = dsin(_rotation[1]);
    var _cz = dcos(_rotation[2]);
    var _sz = dsin(_rotation[2]);
    
    return [
        _scale[0] * (_cy * _cz),                   _scale[0] * (_cy * _sz),                   _scale[0] * (-_sy),      0,
        _scale[1] * (_sx * _sy * _cz - _cx * _sz), _scale[1] * (_sx * _sy * _sz + _cx * _cz), _scale[1] * (_sx * _cy), 0,
        _scale[2] * (_cx * _sy * _cz + _sx * _sz), _scale[2] * (_cx * _sy * _sz - _sx * _cz), _scale[2] * (_cx * _cy), 0,
        _translation[0],                           _translation[1],                           _translation[2],         1
    ];
}