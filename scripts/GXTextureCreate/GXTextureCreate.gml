// Feather disable all

function GXTextureCreate(_buffer, _offset, _byteSize, _description)
{
    if (!buffer_exists(_buffer))
    {
        __GXError("GXTextureCreate: the buffer does not exist");
    }

    if (!is_struct(_description) || !struct_exists(_description, "format") || !struct_exists(_description, "width"))
    {
        __GXError("GXTextureCreate: the description needs at least a format and a width");
    }

    var _width = _description.width;
    var _height = _description[$ "height"] ?? 1;
    var _depth = _description[$ "depth"] ?? 1;
    var _mips = _description[$ "mips"] ?? 1;
    var _array = _description[$ "array"] ?? 1;
    var _cube = _description[$ "cube"] ?? false;
    var _dimension = _description[$ "dimension"] ?? ((_depth > 1) ? 3 : 2);
    var _freeze = _description[$ "freeze"] ?? false;
    var _name = _description[$ "name"] ?? "";

    // for a cube map the array count is in cubes, and D3D wants faces
    var _arraySize = _cube ? (_array * 6) : _array;

    var _handle = __GXTextureCreate(_buffer, buffer_get_size(_buffer), _offset, _byteSize, _description.format, _width, _height, _depth, _mips, _arraySize, _cube, _dimension, _freeze, _name);

    if (_handle < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _handle;
}