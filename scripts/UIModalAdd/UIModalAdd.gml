// Feather disable all

///
/// Add a new modal
///
/// @param {String} uid The unique uid of the modal
/// @param {String} title The title of the modal
/// @param {Struct} modal The modal
/// @param {Real} width The percentage width of the modal
/// @param {Real} height The percentage height of the modal
/// @param {Bool} [allowClose] Whether the modal is allowed to be closed
/// @param {Bool} [fixedSize] Whether the modal has a fixed size or not
function UIModalAdd(_uid, _title, _modal, _width, _height, _allowClose = false, _fixedSize = false)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (!is_string(_uid) || _uid == "" || !is_string(_title))
        {
            __UIWarn("A modal needs a name and a title, and both must be strings.");
            return;
        }
        
        if (variable_struct_exists(__modals, _uid))
        {
            __UIWarn($"Modal `{_uid}` is already defined.");
            return;
        }
        
        if (!variable_struct_exists(__modals, _uid))
        {
            __modals[$ _uid] = {
                uid: _uid,
                title: _title,
                label: $"{_title}###{_uid}",
                open: false,
                closed: false,
                modal: _modal,
                width: _width,
                height: _height,
                allowClose: _allowClose,
                fixedSize: _fixedSize,
            };
        }
    }
}