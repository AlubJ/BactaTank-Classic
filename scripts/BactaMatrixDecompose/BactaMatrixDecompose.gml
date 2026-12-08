// Feather disable all

function BactaMatrixDecompose(_matrix)
{
    var _m = _matrix;
    
    var _scaleX = point_distance_3d(0, 0, 0, _m[0], _m[1], _m[2]);
    var _scaleY = point_distance_3d(0, 0, 0, _m[4], _m[5], _m[6]);
    var _scaleZ = point_distance_3d(0, 0, 0, _m[8], _m[9], _m[10]);
    
    var _determinant = _m[0] * (_m[5] * _m[10] - _m[6] * _m[9])
                     - _m[1] * (_m[4] * _m[10] - _m[6] * _m[8])
                     + _m[2] * (_m[4] * _m[9] - _m[5] * _m[8]);
    
    if (_determinant < 0)
    {
        _scaleX = -_scaleX;
    }
    
    var _ix = (_scaleX != 0) ? 1 / _scaleX : 0;
    var _iy = (_scaleY != 0) ? 1 / _scaleY : 0;
    var _iz = (_scaleZ != 0) ? 1 / _scaleZ : 0;
    
    var _r00 = _m[0] * _ix;
    var _r01 = _m[1] * _ix;
    var _r02 = _m[2] * _ix;
    var _r11 = _m[5] * _iy;
    var _r12 = _m[6] * _iy;
    var _r21 = _m[9] * _iz;
    var _r22 = _m[10] * _iz;
    
    var _rotationX = 0;
    var _rotationY = darcsin(clamp(-_r02, -1, 1));
    var _rotationZ = 0;
    
    if (abs(_r02) < 0.9999)
    {
        _rotationX = darctan2(_r12, _r22);
        _rotationZ = darctan2(_r01, _r00);
    }
    else
    {
        _rotationX = darctan2(-_r21, _r11);
    }
    
    return {
        translation: [ _m[12], _m[13], _m[14] ],
        rotation: [ _rotationX, _rotationY, _rotationZ ],
        scale: [ _scaleX, _scaleY, _scaleZ ],
    };
}