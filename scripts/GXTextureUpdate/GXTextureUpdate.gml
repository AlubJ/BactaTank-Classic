// Feather disable all

function GXTextureUpdate(_texture, _buffer, _offset, _byteSize, _mip = 0, _slice = 0, _region = undefined)
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXTextureUpdate: the buffer does not exist");
    }

    var _x = 0;
    var _y = 0;
    var _z = 0;
    var _width = -1;
    var _height = -1;
    var _depth = -1;

    if (is_struct(_region))
    {
        _x = _region[$ "x"] ?? 0;
        _y = _region[$ "y"] ?? 0;
        _z = _region[$ "z"] ?? 0;
        _width = _region[$ "width"] ?? -1;
        _height = _region[$ "height"] ?? -1;
        _depth = _region[$ "depth"] ?? -1;
    }

    var _result = __GXTextureUpdate(_texture, _buffer, buffer_get_size(_buffer), _offset, _byteSize, _mip, _slice, _x, _y, _z, _width, _height, _depth);

    if (!_result)
    {
        __GXTrace(__GXGetLastError());
    }

    return _result;
}