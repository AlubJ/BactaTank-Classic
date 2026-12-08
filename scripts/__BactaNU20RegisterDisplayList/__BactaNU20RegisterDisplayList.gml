// Feather disable all

/// @self BactaNU20
function __BactaNU20RegisterDisplayList(_target)
{
    var _list = __RegisterFields("displayList", _target, 0x44, _system.__nu20DisplayListFields);
    
    if (_list.renderState != 0 && !__IsGarbage(_list.renderState))
    {
        __RegisterFields("renderState", _list.renderState, __GetRenderStateSize(), [  ]);
    }
    
    __RegisterHeadItem(_list.headFirst);
    __RegisterHeadItem(_list.headLast);
}