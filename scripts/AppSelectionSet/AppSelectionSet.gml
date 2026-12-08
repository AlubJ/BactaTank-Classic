// Feather disable all

function AppSelectionSet(_selected, _record = true)
{
    static _system = __AppSystem();
    
    with (_system)
    {
        __selectedItem = _selected;
        __selectionAnchor = AppSelectionGetIndex();
        __selectedIndices = (_selected != "") ? [ __selectionAnchor ] : [  ];
        
        if (_record)
        {
            __AppSelectionHistoryPush(_selected);
        }
    }
}