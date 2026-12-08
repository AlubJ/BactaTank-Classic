// Feather disable all

function GXDebugGetVideoMemory()
{
    var _memory = __GXDebugGetVideoMemory();

    if (is_undefined(_memory))
    {
        __GXTrace(__GXGetLastError());
    }

    return _memory;
}