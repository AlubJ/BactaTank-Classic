// Feather disable all

function GXShaderCreate(_source, _vsEntry, _psEntry, _defines = undefined, _name = "")
{
    var _handle = __GXShaderCreate(_source, _vsEntry, _psEntry, _defines, _name);

    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _handle;
}
