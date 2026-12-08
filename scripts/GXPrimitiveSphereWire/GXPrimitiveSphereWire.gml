// Feather disable all

function GXPrimitiveSphereWire(_slices = 24, _stacks = 12, _name = "GXPrimitiveSphereWire")
{
    __GXPrimitiveCheckDetail("GXPrimitiveSphereWire", _slices, _stacks, 2);

    var _vertices = [];
    __GXPrimitiveSphereLines(_vertices, _slices, _stacks, 0, pi);

    return __GXPrimitiveFinish(_vertices, false, _name);
}