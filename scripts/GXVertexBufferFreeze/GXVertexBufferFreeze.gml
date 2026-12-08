// Feather disable all

function GXVertexBufferFreeze(_handle)
{
    var _result = __GXVertexBufferFreeze(_handle);
    
    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }
    
    return _result;
}