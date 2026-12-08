// Feather disable all

function __AppSelectionHistoryFind(_direction)
{
    static _system = __AppSystem();
    
    with (_system)
    {
        var _index = __selectionHistoryIndex + _direction;
        
        repeat ((_direction < 0) ? __selectionHistoryIndex : (array_length(__selectionHistory) - __selectionHistoryIndex - 1))
        {
            if (__AppSelectionIsValid(__selectionHistory[_index]))
            {
                return _index;
            }
            
            _index += _direction;
        }
        
        return -1;
    }
}