// Feather disable all

/// @self BactaNU20
function __BactaNU20ParseMaterialAnimations(_offset)
{
    repeat (256)
    {
        if (_offset == undefined || _offset == 0 || __IsGarbage(_offset) || __registry.table[$ string(_offset)] != undefined)
        {
            break;
        }
        
        var _set = __RegisterFields("materialAnimation", _offset, 0x10, _system.__nu20MaterialAnimationFields);
        __RegisterData("materialAnimationIndices", _set.indices, _set.count * 4);
        
        _offset = _set.next;
    }
}