// Feather disable all

/// @self __BactaClassNU20
function __BactaNU20ParsePointerArray(_type, _offset, _count, _onElement)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    var _targets = __ReadPointerArray(_offset, _count);
    __Register(_type, _offset, _count * 4, _targets);
    
    var _i = 0;
    repeat (_count)
    {
        var _target = _targets[_i];
        
        if (_target != undefined && _target != 0 && !__IsGarbage(_target))
        {
            _onElement(_target);
        }
        
        _i++;
    }
}
