// Feather disable all

function GXShaderSetUniform(_shader, _name, _value)
{
    var _result = __GXShaderSetUniform(_shader, _name, _value);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}
