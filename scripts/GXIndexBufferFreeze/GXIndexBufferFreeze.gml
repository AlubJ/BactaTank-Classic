// Feather disable all

function GXIndexBufferFreeze(_handle)
{
    var _result = __GXIndexBufferFreeze(_handle);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}