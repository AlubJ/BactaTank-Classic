// Feather disable all

function GXRenderStateSetBlendFactor(_state, _color)
{
    if (!is_array(_color) || array_length(_color) != 4)
    {
        __GXError("GXRenderStateSetBlendFactor: the colour must be an array of four numbers [r, g, b, a]");
    }

    var _result = true;
    
    var _i = 0
    repeat (4)
    {
        _result = __GXRenderStateSetNumber(_state, 9 + _i, _color[_i]) && _result;
        _i++;
    }

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}