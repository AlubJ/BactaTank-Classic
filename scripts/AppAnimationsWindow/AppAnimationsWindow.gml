function AppAnimationsWindow() : UIWindow("window.animations", "Animations") constructor
{
    __shortcutScope = "window.animations";
    
    static render = function (_width, _height)
    {
        if (!BactaModelIsOpen())
        {
            ImGuiText("There is no model currently open.");
            return;
        }
        
        var _entries = AppPreviewGetEntries();
        var _active = AppPreviewGetActive();
        
        if (ImGuiBeginChild("Animations", -1, -1, ImGuiChildFlags.Border))
        {
            var _tagX = ImGuiGetWindowWidth() - 80;
            
            var _i = 0;
            repeat (array_length(_entries))
            {
                var _entry = _entries[_i];
                
                ImGuiPushID(_i);
                
                if (ImGuiSelectable(_entry.name, AppPreviewIsEntryActive(_entry)))
                {
                    AppPreviewSetActive(_entry);
                }
                
                if (ImGuiIsItemClicked(ImGuiMouseButton.Right))
                {
                    UIContextMenuOpen("contextMenu.animation", [ _entry ]);
                }
                
                ImGuiSameLine(_tagX);
                ImGuiTextDisabled(((_entry.animation != undefined) ? "AN3 " : "        ") + ((_entry.blend != undefined) ? "BSA" : ""));
                
                ImGuiPopID();
                
                _i++;
            }
            
            if (array_length(_entries) <= 0)
            {
                ImGuiTextDisabled("Right click or use the Animation menu to open an .an3 or .bsa file or a folder of them.");
            }
            
            if (ImGuiIsWindowHovered() && !ImGuiIsAnyItemHovered() && ImGuiIsMouseClicked(ImGuiMouseButton.Right))
            {
                UIContextMenuOpen("contextMenu.animation");
            }
        }
        
        ImGuiEndChild();
        
        var _drop = UIDropTargetWindow("animations", 10);
        
        if (_drop != undefined && __AppDropAccept(_drop.files, [ "an3", "bsa" ], "Animations"))
        {
            CmdrCommandRun("preview.open", [ _drop.files ]);
        }
    }
}