// Feather disable all

function __GXPrimitiveSphereLines(_vertices, _slices, _stacks, _phiStart, _phiEnd)
{
    var _i = 1;
    repeat (_stacks)
    {
        var _phi = lerp(_phiStart, _phiEnd, _i / _stacks);
        var _radius = sin(_phi) * 0.5;
        var _y = cos(_phi) * 0.5;
        
        var _j = 0;
        repeat (_slices)
        {
            var _thetaA = 2 * pi * _j / _slices;
            var _thetaB = 2 * pi * (_j + 1) / _slices;
            __GXPrimitiveLine(_vertices, cos(_thetaA) * _radius, _y, sin(_thetaA) * _radius, cos(_thetaB) * _radius, _y, sin(_thetaB) * _radius);
            
            _j++;
        }
        
        _i++;
    }
    
    var _j = 0;
    repeat (_slices)
    {
        var _theta = 2 * pi * _j / _slices;
        
        var _i = 0;
        repeat (_stacks)
        {
            var _phiA = lerp(_phiStart, _phiEnd, _i / _stacks);
            var _phiB = lerp(_phiStart, _phiEnd, (_i + 1) / _stacks);
            __GXPrimitiveLine(_vertices,
                sin(_phiA) * cos(_theta) * 0.5, cos(_phiA) * 0.5, sin(_phiA) * sin(_theta) * 0.5,
                sin(_phiB) * cos(_theta) * 0.5, cos(_phiB) * 0.5, sin(_phiB) * sin(_theta) * 0.5);
            
            _i++;
        }
        _j++;
    }
}
