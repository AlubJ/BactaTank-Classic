// Feather disable all

function GXShaderGetUniforms(_shader)
{
    var _list = __GXShaderGetUniforms(_shader);

    if (is_undefined(_list))
    {
        __GXTrace(__GXGetLastError());
    }

    return _list;
}
