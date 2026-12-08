// Feather disable all

function GXShaderSetSampler(_shader, _name, _sampler)
{
    var _result = __GXShaderSetSampler(_shader, _name, _sampler);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}