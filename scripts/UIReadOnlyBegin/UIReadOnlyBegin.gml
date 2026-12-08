// Feather disable all

function UIReadOnlyBegin()
{
    static _system = __UISystem();
    
    _system.__readOnlyDepth++;
}