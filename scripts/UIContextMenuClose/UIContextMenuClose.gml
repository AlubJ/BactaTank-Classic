// Feather disable all

function UIContextMenuClose()
{
    static _system = __UISystem();
    
    if (_system.__contextMenu != undefined)
    {
        _system.__contextMenu.closeRequested = true;
    }
}