// Feather disable all

function GXPrimitiveSphereSolid(_slices = 24, _stacks = 12, _name = "GXPrimitiveSphereSolid")
{
    __GXPrimitiveCheckDetail("GXPrimitiveSphereSolid", _slices, _stacks, 2);

    var _vertices = [];
    __GXPrimitiveSphereBand(_vertices, _slices, _stacks, 0, pi, 0, 1);

    return __GXPrimitiveFinish(_vertices, true, _name);
}