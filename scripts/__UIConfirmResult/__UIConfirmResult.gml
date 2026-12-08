// Feather disable all

function __UIConfirmResult(_result, _args)
{
    var _onConfirm = _args[4];
    var _onCancel = _args[5];
    
    if (_result == true)
    {
        if (is_callable(_onConfirm)) _onConfirm();
    }
    else if (is_callable(_onCancel))
    {
        _onCancel();
    }
}