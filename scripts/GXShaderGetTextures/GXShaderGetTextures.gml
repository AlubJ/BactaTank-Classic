// Feather disable all

function GXShaderGetTextures(_shader)
{
    var _list = __GXShaderGetTextures(_shader);

    if (is_undefined(_list))
    {
        __GXTrace(__GXGetLastError());
    }

    return _list;
}