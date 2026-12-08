// Feather disable all

///
/// Add a context menu
///
/// @param {String} name
/// @param {Struct.UIContextMenu} menu
/// @param {Bool} _keepOpen
function UIContextMenuAdd(_name, _menu, _keepOpen = false)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (variable_struct_exists(__contextMenus, _name))
        {
            __UIWarn($"Context menu `{_name}` is already defined.");
            return;
        }
        
        __contextMenus[$ _name] = {
            menu: _menu,
            keepOpen: _keepOpen,
        };
    }
}