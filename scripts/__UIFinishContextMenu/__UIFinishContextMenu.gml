// Feather disable all

function __UIFinishContextMenu()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _entry = __contextMenu;
        
        if (_entry == undefined) return;
        
        __contextMenu = undefined;
        
        if (_entry.opened)
        {
            var _menu = __contextMenus[$ _entry.name].menu;
            method_call(method(_menu, _menu.deinit), [  ]);
        }
    }
}