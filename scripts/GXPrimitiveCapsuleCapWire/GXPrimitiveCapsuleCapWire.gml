// Feather disable all

function GXPrimitiveCapsuleCapWire(_top = true, _slices = 24, _stacks = 6, _name = "GXPrimitiveCapsuleCapWire")
{
    __GXPrimitiveCheckDetail("GXPrimitiveCapsuleCapWire", _slices, _stacks, 1);

    var _vertices = [];

    if (_top)
    {
        __GXPrimitiveSphereLines(_vertices, _slices, _stacks, 0, pi / 2);
    }
    else
    {
        __GXPrimitiveSphereLines(_vertices, _slices, _stacks, pi / 2, pi);
    }

    return __GXPrimitiveFinish(_vertices, false, _name);
}