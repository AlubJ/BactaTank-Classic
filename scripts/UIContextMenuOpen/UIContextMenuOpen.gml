// Feather disable all

function UIContextMenuOpen(_name, _args = [  ])
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__contextMenus, _name))
        {
            __UIWarn($"Context menu `{_name}` does not exist.");
            return;
        }
        
        if (!is_array(_args))
        {
            __UIWarn($"The arguments for context menu `{_name}` should be an array.");
            _args = [ _args ];
        }
        
        __UIFinishContextMenu();
        
        __contextMenu = {
            name: _name,
            id: "##ctx_" + _name,
            args: _args,
            pendingOpen: true,
            opened: false,
            closeRequested: false,
        };
    }
}