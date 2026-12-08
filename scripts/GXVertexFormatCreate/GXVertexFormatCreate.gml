// Feather disable all

function GXVertexFormatCreate(_layout, _name = "")
{
    var _handle = __GXVertexFormatCreate(_layout, _name);

    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _handle;
}
