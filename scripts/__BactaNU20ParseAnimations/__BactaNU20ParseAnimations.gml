// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseAnimations()
{
    var _count = __registry.root.animationCount;
    var _offset = __registry.root.animations;
    
    if (_count <= 0 || _offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    var _targets = __ReadPointerArray(_offset, _count);
    __Register("animationSlots", _offset, _count * 4, _targets);
    
    var _i = 0;
    repeat (_count)
    {
        __RegisterAnimation(_targets[_i]);
        _i++;
    }
}