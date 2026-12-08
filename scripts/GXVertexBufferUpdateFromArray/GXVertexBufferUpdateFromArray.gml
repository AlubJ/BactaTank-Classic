// Feather disable all

function GXVertexBufferUpdateFromArray(_handle, _vertices, _dstVertex = 0)
{
    if (!is_array(_vertices))
    {
        __GXError("GXVertexBufferUpdateFromArray: the vertices argument is not an array");
    }

    var _result = __GXVertexBufferUpdateFromArray(_handle, _vertices, _dstVertex);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}
