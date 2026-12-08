// Feather disable all

function __UIEnsureBuiltInModals()
{
    static _registered = false;
    
    if (!_registered)
    {
        _registered = true;
        UIModalAdd("ui.confirm", "Confirm", new __UIModalConfirm(), 420, 0, false, true);
        UIModalAdd("ui.error", "Error", new __UIModalError(), 420, 0, false, true);
        UIModalAdd("ui.task", "Working", new __UIModalTask(), 420, 0, false, true);
    }
}