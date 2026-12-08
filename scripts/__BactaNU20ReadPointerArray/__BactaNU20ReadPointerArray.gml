// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ReadPointerArray(_offset, _count)
{
    var _targets = array_create(_count, 0);
    
    var _i = 0;
    repeat (_count)
    {
        _targets[_i] = __Ptr(_offset + _i * 4);
        _i++;
    }
    
    return _targets;
}
