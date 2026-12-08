// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20WritePointerArray(_offset, _targets)
{
    var _i = 0;
    repeat (array_length(_targets))
    {
        var _target = _targets[_i];
        
        if (_target != undefined)
        {
            __WritePointer(_offset + _i * 4, _target);
        }
        
        _i++;
    }
}
