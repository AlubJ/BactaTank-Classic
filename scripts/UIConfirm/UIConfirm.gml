// Feather disable all

function UIConfirm(_title, _message, _onConfirm = undefined, _onCancel = undefined, _confirmLabel = "Ok", _cancelLabel = "Cancel")
{
    __UIEnsureBuiltInModals();
    
    UIModalOpen("ui.confirm", [
        _title,
        _message,
        _confirmLabel,
        _cancelLabel,
        _onConfirm,
        _onCancel,
    ], __UIConfirmResult);
}