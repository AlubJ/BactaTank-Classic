// Feather disable all

function __UIRenderContextMenu()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _entry = __contextMenu;
        
        if (_entry == undefined) return;
        
        if (__contextMenuFrame == ImGuiGetFrameCount())
        {
            return;
        }
        
        __contextMenuFrame = ImGuiGetFrameCount();
        
        var _definition = __contextMenus[$ _entry.name];
        var _menu = _definition.menu;
        
        if (_entry.pendingOpen)
        {
            _entry.pendingOpen = false;
            _entry.opened = true;
            
            method_call(method(_menu, _menu.init), _entry.args);
            ImGuiOpenPopup(_entry.id);
        }
        
        if (ImGuiBeginPopup(_entry.id))
        {
            if (_definition.keepOpen)
            {
                ImGuiPushItemFlag(ImGuiItemFlags.AutoClosePopups, false);
            }
            
            _menu.render();
            
            if (_definition.keepOpen)
            {
                ImGuiPopItemFlag();
            }
            
            if (_entry.closeRequested)
            {
                ImGuiCloseCurrentPopup();
            }
            
            ImGuiEndPopup();
        }
        else
        {
            __UIFinishContextMenu();
        }
    }
}