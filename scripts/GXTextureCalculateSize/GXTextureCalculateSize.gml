// Feather disable all

function GXTextureCalcSize(_format, _width, _height = 1, _depth = 1, _mips = 1, _array = 1, _cube = false, _dimension = undefined)
{
    _dimension ??= (_depth > 1) ? 3 : 2;

    var _arraySize = _cube ? (_array * 6) : _array;
    var _size = __GXTextureCalcSize(_format, _width, _height, _depth, _mips, _arraySize, _cube, _dimension);

    if (_size < 0)
    {
        __GXTrace(__GXGetLastError());
    }

    return _size;
}