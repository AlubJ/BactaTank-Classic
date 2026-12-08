// Feather disable all

function GXTextureSetName(_handle, _name)
{
    var _result = __GXTextureSetName(_handle, _name);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}
