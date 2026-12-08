// Feather disable all

function GXPrimitiveCursorWire(_name = "GXPrimitiveCursorWire")
{
    var _vertices = [];

    __GXPrimitiveLine(_vertices, -0.5, 0, 0, 0.5, 0, 0);
    __GXPrimitiveLine(_vertices, 0, -0.5, 0, 0, 0.5, 0);
    __GXPrimitiveLine(_vertices, 0, 0, -0.5, 0, 0, 0.5);

    return __GXPrimitiveFinish(_vertices, false, _name);
}