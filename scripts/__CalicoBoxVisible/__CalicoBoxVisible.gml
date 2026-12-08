// Feather disable all

/// @ignore
function __CalicoBoxVisible(_planes, _center, _extent)
{
    var _p = 0;
    repeat (6)
    {
        var _a = _planes[_p * 4];
        var _b = _planes[_p * 4 + 1];
        var _c = _planes[_p * 4 + 2];
        var _d = _planes[_p * 4 + 3];
        
        var _distance = _a * _center[0] + _b * _center[1] + _c * _center[2] + _d;
        var _radius = abs(_a) * _extent[0] + abs(_b) * _extent[1] + abs(_c) * _extent[2];
        
        if (_distance + _radius < 0)
        {
            return false;
        }
        
        _p++;
    }
    
    return true;
}