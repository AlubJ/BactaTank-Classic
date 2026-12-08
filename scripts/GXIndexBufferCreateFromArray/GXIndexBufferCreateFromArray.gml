// Feather disable all

function GXIndexBufferCreateFromArray(_indices, _indexSize, _freeze = false, _name = "")
{
    if (!is_array(_indices))
    {
        __GXError("GXIndexBufferCreateFromArray: the indices argument is not an array");
    }

    var _handle = __GXIndexBufferCreateFromArray(_indices, _indexSize, _freeze, _name);

    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _handle;
}
