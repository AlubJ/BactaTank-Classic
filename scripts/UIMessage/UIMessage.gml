// Feather disable all

function UIMessage(_title, _message, _onClose = undefined, _closeLabel = "Ok")
{
    __AppTrace($"UIMessage: {_title} {_message}");
    
    __UIEnsureBuiltInModals();
    
    UIModalOpen("ui.confirm", [
        _title,
        _message,
        _closeLabel,
        undefined,
        _onClose,
        undefined,
    ], __UIConfirmResult);
}