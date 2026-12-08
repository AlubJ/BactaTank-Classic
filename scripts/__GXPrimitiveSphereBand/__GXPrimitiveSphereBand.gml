// Feather disable all

function __GXPrimitiveSphereBand(_vertices, _slices, _stacks, _phiStart, _phiEnd, _v0, _v1)
{
    var _i = 0;
    repeat (_stacks)
    {
        var _phiA = lerp(_phiStart, _phiEnd, _i / _stacks);
        var _phiB = lerp(_phiStart, _phiEnd, (_i + 1) / _stacks);
        var _vA = lerp(_v0, _v1, _i / _stacks);
        var _vB = lerp(_v0, _v1, (_i + 1) / _stacks);

        var _topPole = abs(sin(_phiA)) < 0.000001;
        var _bottomPole = abs(sin(_phiB)) < 0.000001;

        var _j = 0;
        repeat (_slices)
        {
            var _thetaA = 2 * pi * _j / _slices;
            var _thetaB = 2 * pi * (_j + 1) / _slices;
            var _uA = _j / _slices;
            var _uB = (_j + 1) / _slices;

            var _aX = sin(_phiA) * cos(_thetaA);
            var _aY = cos(_phiA);
            var _aZ = sin(_phiA) * sin(_thetaA);
            var _bX = sin(_phiA) * cos(_thetaB);
            var _bZ = sin(_phiA) * sin(_thetaB);
            var _cX = sin(_phiB) * cos(_thetaB);
            var _cY = cos(_phiB);
            var _cZ = sin(_phiB) * sin(_thetaB);
            var _dX = sin(_phiB) * cos(_thetaA);
            var _dZ = sin(_phiB) * sin(_thetaA);

            if (!_topPole)
            {
                __GXPrimitiveVertex(_vertices, _aX * 0.5, _aY * 0.5, _aZ * 0.5, _aX, _aY, _aZ, _uA, _vA);
                __GXPrimitiveVertex(_vertices, _bX * 0.5, _aY * 0.5, _bZ * 0.5, _bX, _aY, _bZ, _uB, _vA);
                __GXPrimitiveVertex(_vertices, _dX * 0.5, _cY * 0.5, _dZ * 0.5, _dX, _cY, _dZ, _uA, _vB);
            }

            if (!_bottomPole)
            {
                __GXPrimitiveVertex(_vertices, _bX * 0.5, _aY * 0.5, _bZ * 0.5, _bX, _aY, _bZ, _uB, _vA);
                __GXPrimitiveVertex(_vertices, _cX * 0.5, _cY * 0.5, _cZ * 0.5, _cX, _cY, _cZ, _uB, _vB);
                __GXPrimitiveVertex(_vertices, _dX * 0.5, _cY * 0.5, _dZ * 0.5, _dX, _cY, _dZ, _uA, _vB);
            }
            
            _j++;
        }
        
        _i++;
    }
}