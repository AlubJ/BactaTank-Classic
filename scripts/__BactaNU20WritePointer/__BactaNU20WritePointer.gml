// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20WritePointer(_location, _target)
{
    if (is_struct(_target))
    {
        var _object = _target.__object;
        
        if (!is_struct(_object))
        {
            __BactaFail($"Pointer at {_location} points to nothing, the exporter should've emitted it.");
            _target = 0;
        }
        else if (_object.offset < 0)
        {
            __BactaFail($"Pointer at {_location} points to a {_object[$ "type"] ?? _object.tag} which hasn't been created.");
            _target = 0;
        }
        else
        {
            _target = _object.offset + _target.__add;
        }
    }
    
    buffer_jump(__write.buffer, _location);
    buffer_write(__write.buffer, buffer_s32, (_target == 0) ? 0 : _target - _location);
    buffer_jump(__write.buffer, 0);
    
    array_push(__write.pointers, _location);
}
