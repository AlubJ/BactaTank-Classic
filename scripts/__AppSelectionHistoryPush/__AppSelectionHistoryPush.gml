// Feather disable all

function __AppSelectionHistoryPush(_selected)
{
    static _system = __AppSystem();
    
    with (_system)
    {
        if (_selected == "")
        {
            return;
        }
        
        if (__selectionHistoryIndex >= 0 && __selectionHistory[__selectionHistoryIndex] == _selected)
        {
            return;
        }
        
        array_resize(__selectionHistory, __selectionHistoryIndex + 1);
        array_push(__selectionHistory, _selected);
        
        if (array_length(__selectionHistory) > APP_SELECTION_HISTORY_MAX)
        {
            array_delete(__selectionHistory, 0, 1);
        }
        
        __selectionHistoryIndex = array_length(__selectionHistory) - 1;
    }
}