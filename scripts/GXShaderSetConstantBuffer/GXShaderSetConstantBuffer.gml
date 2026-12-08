// Feather disable all

function GXShaderSetConstantBuffer(_shader, _bufferName, _buffer, _srcOffset, _byteSize, _dstOffset = 0)
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXShaderSetConstantBuffer: the buffer does not exist");
    }

    var _result = __GXShaderSetConstantBuffer(_shader, _bufferName, _buffer, buffer_get_size(_buffer), _srcOffset, _byteSize, _dstOffset);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}
