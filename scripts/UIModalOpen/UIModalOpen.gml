// Feather disable all

///
/// Open a modal on top of whatever is open.
///
/// @param {String} uid
/// @param {Array} [args] Passed to the modal's init(args)
/// @param {Function} [callback] Called as callback(result, args) when it closes
function UIModalOpen(_uid, _args = [  ], _callback = undefined)
{
    __UIEnsureBuiltInModals();
    
    static _system = __UISystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__modals, _uid))
        {
            __UIWarn($"Modal `{_uid}` does not exist.");
            return;
        }
        
        if (!is_array(_args))
        {
            __UIWarn($"The arguments for modal `{_uid}` should be an array.");
            _args = [ _args ];
        }
        
        array_push(__modalQueue, {
            uid: _uid,
            label: __modals[$ _uid].label,
            args: _args,
            callback: _callback,
            result: undefined,
            pendingOpen: true,
            opened: false,
            closeRequested: false,
        });
    }
}