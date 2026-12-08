// Feather disable all

function GXBegin()
{
    draw_flush();
    
    var _result = __GXBegin();
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}