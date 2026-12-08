// Feather disable all

function GXPrimitiveGridWire(_up = GX_AXIS_Y, _size = 10, _cellSize = 1, _name = "GXPrimitiveGridWire")
{
    if (_up != GX_AXIS_X && _up != GX_AXIS_Y && _up != GX_AXIS_Z)
    {
        __GXError("GXPrimitiveGridWire: up must be GX_AXIS_X, GX_AXIS_Y or GX_AXIS_Z");
    }
    
    if (_cellSize <= 0 || _size <= 0)
    {
        __GXError("GXPrimitiveGridWire: size and cell size must be more than 0");
    }
    
    var _cells = max(1, round(_size / _cellSize));
    
    if (_cells > 4096)
    {
        __GXError("GXPrimitiveGridWire: that is " + string(_cells) + " cells across; the most is 4096");
    }
    
    var _axisA = (_up == GX_AXIS_X) ? GX_AXIS_Y : GX_AXIS_X;
    var _axisB = (_up == GX_AXIS_Z) ? GX_AXIS_Y : GX_AXIS_Z;
    
    var _half = _cells * _cellSize / 2;
    var _vertices = [];
    
    var _i = 0;
    repeat (_cells + 1)
    {
        var _position = -_half + _i * _cellSize;
        
        var _from = [0, 0, 0];
        var _to = [0, 0, 0];
        _from[_axisA] = -_half;
        _to[_axisA] = _half;
        _from[_axisB] = _position;
        _to[_axisB] = _position;
        __GXPrimitiveLine(_vertices, _from[0], _from[1], _from[2], _to[0], _to[1], _to[2]);
        
        _from[_axisA] = _position;
        _to[_axisA] = _position;
        _from[_axisB] = -_half;
        _to[_axisB] = _half;
        __GXPrimitiveLine(_vertices, _from[0], _from[1], _from[2], _to[0], _to[1], _to[2]);
        
        _i++;
    }

    return __GXPrimitiveFinish(_vertices, false, _name);
}