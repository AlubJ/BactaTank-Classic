// Feather disable all

function AppSelectionGet()
{
    static _system = __AppSystem();
    
    return _system.__selectedItem;
}