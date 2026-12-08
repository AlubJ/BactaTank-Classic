// Feather disable all

function GXShaderSetTexture(_shader, _name, _texture)
{
    var _result = __GXShaderSetTexture(_shader, _name, _texture);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}