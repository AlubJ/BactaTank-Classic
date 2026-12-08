// Feather disable all

function UIError(_title, _message, _confirmLabel = "Ok", _copyLabel = "Copy")
{
    __UIEnsureBuiltInModals();
    
    UIModalOpen("ui.error", [
        _title,
        _message,
        _confirmLabel,
        _copyLabel,
        undefined,
        undefined,
    ], __UIConfirmResult);
}