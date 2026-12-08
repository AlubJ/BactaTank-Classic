// Feather disable all

function GXIndexBufferUpdateFromArray(_handle, _indices, _dstIndex = 0)
{
    if (!is_array(_indices))
    {
        __GXError("GXIndexBufferUpdateFromArray: the indices argument is not an array");
    }

    var _result = __GXIndexBufferUpdateFromArray(_handle, _indices, _dstIndex);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}
