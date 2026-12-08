// Feather disable all

function UIReadOnlyEnd()
{
    static _system = __UISystem();
    
    _system.__readOnlyDepth = max(0, _system.__readOnlyDepth - 1);
}