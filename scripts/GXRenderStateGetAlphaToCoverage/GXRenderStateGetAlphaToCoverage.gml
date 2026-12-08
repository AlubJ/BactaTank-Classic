// Feather disable all

function GXRenderStateGetAlphaToCoverage(_state)
{
    var _value = __GXRenderStateGetNumber(_state, 2);

    if (is_undefined(_value))
    {
        __GXTrace(__GXGetLastError());
        return undefined;
    }

    return (_value == 1);
}