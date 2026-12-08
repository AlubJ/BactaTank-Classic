// Feather disable all

/// @self BactaNU20
function __BactaNU20RegisterHeadItem(_target)
{
    if (_target == 0 || __IsGarbage(_target) || __registry.table[$ string(_target)] != undefined)
    {
        return;
    }
    
    __RegisterFields("displayHeadItem", _target, 0x10, _system.__nu20DisplayItemFields);
}