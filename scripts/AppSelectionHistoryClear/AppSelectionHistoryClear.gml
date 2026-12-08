// Feather disable all

function AppSelectionHistoryClear()
{
    static _system = __AppSystem();
    
    with (_system)
    {
        __selectionHistory = [  ];
        __selectionHistoryIndex = -1;
    }
}