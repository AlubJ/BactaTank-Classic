// Feather disable all

function GXEnd()
{
    var _result = __GXEnd();
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}