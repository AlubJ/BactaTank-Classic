// Feather disable all

function __GXPrimitiveFinish(_vertices, _solid, _name)
{
    return GXVertexBufferCreateFromArray(_vertices, GXPrimitiveFormat(_solid), 0, true, _name);
}