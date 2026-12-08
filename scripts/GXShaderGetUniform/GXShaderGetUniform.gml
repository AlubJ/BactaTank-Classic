// Feather disable all

function GXShaderGetUniform(_shader, _name)
{
    var _value = __GXShaderGetUniform(_shader, _name);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
    }

    return _value;
}
