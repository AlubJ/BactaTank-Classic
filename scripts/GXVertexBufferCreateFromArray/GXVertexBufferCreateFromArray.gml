// Feather disable all

function GXVertexBufferCreateFromArray(_vertices, _format, _slot = 0, _freeze = false, _name = "")
{
    if (!is_array(_vertices))
    {
        __GXError("GXVertexBufferCreateFromArray: the vertices argument is not an array");
    }

    var _handle = __GXVertexBufferCreateFromArray(_vertices, _format, _slot, _freeze, _name);

    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _handle;
}
