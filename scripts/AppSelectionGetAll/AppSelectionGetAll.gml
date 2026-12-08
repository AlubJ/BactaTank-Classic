// Feather disable all

function AppSelectionGetAll()
{
    static _system = __AppSystem();
    
    var _indices = variable_clone(_system.__selectedIndices);
    array_sort(_indices, true);
    
    return _indices;
}