// Feather disable all

function GXPrimitiveCubeSolid(_name = "GXPrimitiveCubeSolid")
{
    static _faces = [
        [ 1, 0, 0,   0, 1, 0,   0, 0, 1],
        [-1, 0, 0,   0, 0, 1,   0, 1, 0],
        [ 0, 1, 0,   0, 0, 1,   1, 0, 0],
        [ 0,-1, 0,   1, 0, 0,   0, 0, 1],
        [ 0, 0, 1,   1, 0, 0,   0, 1, 0],
        [ 0, 0,-1,   0, 1, 0,   1, 0, 0]
    ];
    
    var _vertices = [];
    
    var _f = 0;
    repeat (6)
    {
        var _face = _faces[_f];
        var _nx = _face[0];
        var _ny = _face[1];
        var _nz = _face[2];
        
        var _aX = _nx * 0.5 - (_face[3] + _face[6]) * 0.5;
        var _aY = _ny * 0.5 - (_face[4] + _face[7]) * 0.5;
        var _aZ = _nz * 0.5 - (_face[5] + _face[8]) * 0.5;
        var _bX = _aX + _face[3];
        var _bY = _aY + _face[4];
        var _bZ = _aZ + _face[5];
        var _cX = _aX + _face[6];
        var _cY = _aY + _face[7];
        var _cZ = _aZ + _face[8];
        var _dX = _bX + _face[6];
        var _dY = _bY + _face[7];
        var _dZ = _bZ + _face[8];
        
        __GXPrimitiveVertex(_vertices, _aX, _aY, _aZ, _nx, _ny, _nz, 0, 1);
        __GXPrimitiveVertex(_vertices, _bX, _bY, _bZ, _nx, _ny, _nz, 1, 1);
        __GXPrimitiveVertex(_vertices, _cX, _cY, _cZ, _nx, _ny, _nz, 0, 0);
        
        __GXPrimitiveVertex(_vertices, _bX, _bY, _bZ, _nx, _ny, _nz, 1, 1);
        __GXPrimitiveVertex(_vertices, _dX, _dY, _dZ, _nx, _ny, _nz, 1, 0);
        __GXPrimitiveVertex(_vertices, _cX, _cY, _cZ, _nx, _ny, _nz, 0, 0);
        
        _f++;
    }

    return __GXPrimitiveFinish(_vertices, true, _name);
}