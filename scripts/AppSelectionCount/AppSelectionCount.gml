// Feather disable all

function AppSelectionCount()
{
    static _system = __AppSystem();
    
    return array_length(_system.__selectedIndices);
}