// Feather disable all

function GXRenderStateSetAlphaOp(_state, _value)
{
    var _result = __GXRenderStateSetString(_state, 5, _value);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}