// Feather disable all

function GXDebugList(_kind)
{
    var _list = __GXDebugList(_kind);

    if (is_undefined(_list))
    {
        __GXTrace(__GXGetLastError());
    }

    return _list;
}