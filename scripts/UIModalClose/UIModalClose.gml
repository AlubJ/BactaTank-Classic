// Feather disable all

///
/// Close the modal that is currently rendering.
///
/// @param {Any} [result] Handed to the callback given to UIOpenModal
function UIModalClose(_result = undefined)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (__currentModal == undefined)
        {
            __UIWarn("UICloseModal must be called while a modal is rendering.");
            return;
        }
        
        __currentModal.result = _result;
        __currentModal.closeRequested = true;
    }
}