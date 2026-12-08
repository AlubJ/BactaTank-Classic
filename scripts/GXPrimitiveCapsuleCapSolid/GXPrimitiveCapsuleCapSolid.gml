// Feather disable all

function GXPrimitiveCapsuleCapSolid(_top = true, _slices = 24, _stacks = 6, _name = "GXPrimitiveCapsuleCapSolid")
{
    __GXPrimitiveCheckDetail("GXPrimitiveCapsuleCapSolid", _slices, _stacks, 1);

    var _vertices = [];

    if (_top)
    {
        __GXPrimitiveSphereBand(_vertices, _slices, _stacks, 0, pi / 2, 0, 1);
    }
    else
    {
        __GXPrimitiveSphereBand(_vertices, _slices, _stacks, pi / 2, pi, 0, 1);
    }

    return __GXPrimitiveFinish(_vertices, true, _name);
}