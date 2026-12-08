// Feather disable all

function GXPrimitiveCapsuleBodySolid(_slices = 24, _name = "GXPrimitiveCapsuleBodySolid")
{
    __GXPrimitiveCheckDetail("GXPrimitiveCapsuleBodySolid", _slices, 1, 1);

    var _vertices = [];

    _j = 0;
    repeat(_slices)
    {
        var _thetaA = 2 * pi * _j / _slices;
        var _thetaB = 2 * pi * (_j + 1) / _slices;
        var _uA = _j / _slices;
        var _uB = (_j + 1) / _slices;

        var _cosA = cos(_thetaA);
        var _sinA = sin(_thetaA);
        var _cosB = cos(_thetaB);
        var _sinB = sin(_thetaB);
        
        __GXPrimitiveVertex(_vertices, _cosA * 0.5, 0.5, _sinA * 0.5, _cosA, 0, _sinA, _uA, 0);
        __GXPrimitiveVertex(_vertices, _cosB * 0.5, 0.5, _sinB * 0.5, _cosB, 0, _sinB, _uB, 0);
        __GXPrimitiveVertex(_vertices, _cosA * 0.5, -0.5, _sinA * 0.5, _cosA, 0, _sinA, _uA, 1);
        
        __GXPrimitiveVertex(_vertices, _cosA * 0.5, -0.5, _sinA * 0.5, _cosA, 0, _sinA, _uA, 1);
        __GXPrimitiveVertex(_vertices, _cosB * 0.5, 0.5, _sinB * 0.5, _cosB, 0, _sinB, _uB, 0);
        __GXPrimitiveVertex(_vertices, _cosB * 0.5, -0.5, _sinB * 0.5, _cosB, 0, _sinB, _uB, 1);
        
        _j++;
    }

    return __GXPrimitiveFinish(_vertices, true, _name);
}