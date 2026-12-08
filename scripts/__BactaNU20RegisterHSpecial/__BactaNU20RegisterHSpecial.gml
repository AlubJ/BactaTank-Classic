// Feather disable all

/// @self BactaNU20
function __BactaNU20RegisterHSpecial(_offset)
{
    if (_offset == undefined || _offset == 0 || __IsGarbage(_offset))
    {
        return;
    }
    
    __RegisterFields("hspecial", _offset, 0x0C, _system.__nu20HSpecialFields);
}