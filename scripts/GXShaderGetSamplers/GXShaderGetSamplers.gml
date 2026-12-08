// Feather disable all

function GXShaderGetSamplers(_shader)
{
    var _list = __GXShaderGetSamplers(_shader);

    if (is_undefined(_list))
    {
        __GXTrace(__GXGetLastError());
    }

    return _list;
}