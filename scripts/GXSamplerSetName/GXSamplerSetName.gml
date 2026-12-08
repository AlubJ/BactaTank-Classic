// Feather disable all

function GXSamplerSetName(_handle, _name)
{
    var _result = __GXSamplerSetName(_handle, _name);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}