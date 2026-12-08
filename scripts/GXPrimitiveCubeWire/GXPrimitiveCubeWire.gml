// Feather disable all

function GXPrimitiveCubeWire(_name = "GXPrimitiveCubeWire")
{
    var _vertices = [];
    
    for (var _a = -0.5; _a <= 0.5; _a += 1)
    {
        for (var _b = -0.5; _b <= 0.5; _b += 1)
        {
            __GXPrimitiveLine(_vertices, -0.5, _a, _b, 0.5, _a, _b);
            __GXPrimitiveLine(_vertices, _a, -0.5, _b, _a, 0.5, _b);
            __GXPrimitiveLine(_vertices, _a, _b, -0.5, _a, _b, 0.5);
        }
    }
    
    return __GXPrimitiveFinish(_vertices, false, _name);
}