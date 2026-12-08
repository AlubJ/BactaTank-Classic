// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20FindObjectAt(_location)
{
    var _i = 0;
    repeat (array_length(__registry.objects))
    {
        var _object = __registry.objects[_i];
        
        if (_location >= _object.offset && _location < _object.offset + _object.size)
        {
            return _object;
        }
        
        _i++;
    }
    
    return undefined;
}
