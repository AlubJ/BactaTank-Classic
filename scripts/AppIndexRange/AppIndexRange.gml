// Feather disable all

function AppIndexRange(_count)
{
    var _indices = array_create(_count, 0);
    
    var _i = 0;
    repeat (_count)
    {
        _indices[_i] = _i;
        _i++;
    }
    
    return _indices;
}