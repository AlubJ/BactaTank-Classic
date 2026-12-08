// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseHSpecialArray(_offset, _boneCount)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    var _targets = __ReadPointerArray(_offset, _boneCount);
    __Register("hspecialArray", _offset, _boneCount * 4, _targets);
    
    var _i = 0;
    repeat (_boneCount)
    {
        __RegisterHSpecial(_targets[_i]);
        _i++;
    }
}