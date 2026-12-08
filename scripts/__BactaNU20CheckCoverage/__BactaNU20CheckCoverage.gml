// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20CheckCoverage()
{
    var _covered = array_create(__file.nu20Size >> 2, false);
    
    var _i = 0;
    repeat (array_length(__registry.objects))
    {
        var _object = __registry.objects[_i];
        var _word = _object.offset >> 2;
        
        repeat (((_object.offset + _object.size + 3) >> 2) - _word)
        {
            _covered[_word] = true;
            _word++;
        }
        
        _i++;
    }
    
    var _missing = 0;
    
    _i = 0;
    repeat (array_length(__registry.pointerLocations))
    {
        if (!_covered[__registry.pointerLocations[_i] >> 2])
        {
            _missing++;
        }
        
        _i++;
    }
    
    LaunchLog($"[Import] Coverage: {array_length(__registry.pointerLocations) - _missing}/{array_length(__registry.pointerLocations)} pointers");
}
