// Feather disable all

function GXPrimitiveCapsuleBodyWire(_slices = 24, _name = "GXPrimitiveCapsuleBodyWire")
{
    __GXPrimitiveCheckDetail("GXPrimitiveCapsuleBodyWire", _slices, 1, 1);
    
    var _vertices = [];
    
    var _j = 0;
    repeat (_slices)
    {
        var _thetaA = 2 * pi * _j / _slices;
        var _thetaB = 2 * pi * (_j + 1) / _slices;
        var _xA = cos(_thetaA) * 0.5;
        var _zA = sin(_thetaA) * 0.5;
        var _xB = cos(_thetaB) * 0.5;
        var _zB = sin(_thetaB) * 0.5;
        
        __GXPrimitiveLine(_vertices, _xA, 0.5, _zA, _xB, 0.5, _zB);
        __GXPrimitiveLine(_vertices, _xA, -0.5, _zA, _xB, -0.5, _zB);
        __GXPrimitiveLine(_vertices, _xA, 0.5, _zA, _xA, -0.5, _zA);
        
        _j++;
    }
    
    return __GXPrimitiveFinish(_vertices, false, _name);
}