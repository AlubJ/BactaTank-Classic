// Feather disable all

function AppSelectionHistoryStep(_direction)
{
    static _system = __AppSystem();
    
    var _index = __AppSelectionHistoryFind(_direction);
    
    if (_index < 0)
    {
        return false;
    }
    
    with (_system)
    {
        __selectionHistoryIndex = _index;
        AppSelectionSet(__selectionHistory[_index], false);
    }
    
    return true;
}