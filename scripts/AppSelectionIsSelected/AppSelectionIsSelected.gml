// Feather disable all

function AppSelectionIsSelected(_type, _index)
{
    static _system = __AppSystem();
    
    return (AppSelectionGetType() == _type) && array_contains(_system.__selectedIndices, _index);
}