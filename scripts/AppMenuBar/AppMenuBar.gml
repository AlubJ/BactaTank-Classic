function AppMenuBar()
{
    if (ImGuiBeginMenu("File"))
    {
        if (ImGuiMenuItem("New Model", CutterBindGet("file.new")))
        {
            CmdrCommandRun("file.new");
        }
        
        if (ImGuiMenuItem("Open Model", CutterBindGet("file.open")))
        {
            CmdrCommandRun("file.open");
        }
        
        ImGuiSeparator();
        
        if (ImGuiBeginMenu("Recent Files"))
        {
            var _recent = AppRecentFilesGetAll();
            var _count = array_length(_recent);
            var _open = undefined;
            
            if (_count == 0)
            {
                ImGuiTextDisabled("No recent files.");
            }
            
            var _i = 0;
            repeat (_count)
            {
                if (ImGuiMenuItem($"{StashFilenameName(_recent[_i])}##{_i}", AppFileGetTypeName(_recent[_i])))
                {
                    _open = _recent[_i];
                }
                
                UITooltip(_recent[_i]);
                _i++;
            }
            
            if (_count > 0)
            {
                ImGuiSeparator();
                
                if (ImGuiMenuItem("Clear Recent Files"))
                {
                    AppRecentFilesClear();
                }
            }
            
            ImGuiEndMenu();
            
            if (_open != undefined)
            {
                CmdrCommandRun("file.import", [ _open ]);
            }
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Save Model", CutterBindGet("file.save"), undefined, AppModelIsEditable()))
        {
            CmdrCommandRun("file.save");
        }
        
        if (ImGuiMenuItem("Save Model As", CutterBindGet("file.save.as"), undefined, AppModelIsEditable()))
        {
            CmdrCommandRun("file.save.as");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Import Model", CutterBindGet("file.import")))
        {
            CmdrCommandRun("file.import");
        }
        
        if (ImGuiMenuItem("Export Model", CutterBindGet("file.export"), undefined, AppModelIsEditable()))
        {
            CmdrCommandRun("file.export");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Exit", "Alt+F4"))
        {
            if (BactaModelIsDirty())
            {
                UIConfirm("Unsaved changes", "Are you sure you want to quit?", AppClose, undefined, "Yes", "No");
            }
            else
            {
                AppClose();
            }
        }
        
        ImGuiEndMenu();
    }
    
    if (ImGuiBeginMenu("Edit"))
    {
        if (ImGuiMenuItem("Undo", CutterBindGet("edit.undo"), undefined, CmdrUndoEnabled()))
        {
            CmdrUndo();
        }
        
        if (ImGuiMenuItem("Redo", CutterBindGet("edit.redo"), undefined, CmdrRedoEnabled()))
        {
            CmdrRedo();
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Back", CutterBindGet("edit.selection.back"), false, CmdrCommandIsEnabled("edit.selection.back")))
        {
            CmdrCommandRun("edit.selection.back");
        }
        
        if (ImGuiMenuItem("Forward", CutterBindGet("edit.selection.forward"), false, CmdrCommandIsEnabled("edit.selection.forward")))
        {
            CmdrCommandRun("edit.selection.forward");
        }
        
        ImGuiSeparator();
        
        var _name = AppSelectionLabel();
        var _text = (_name != "") ? $" {_name}" : "";
        
        if (ImGuiMenuItem($"Duplicate{_text}", CutterBindGet("edit.resource.duplicate"), false, CmdrCommandIsEnabled("edit.resource.duplicate")))
        {
            CmdrCommandRun("edit.resource.duplicate");
        }
        
        if (ImGuiMenuItem($"Remove{_text}", CutterBindGet("edit.resource.remove"), false, CmdrCommandIsEnabled("edit.resource.remove")))
        {
            CmdrCommandRun("edit.resource.remove");
        }
        
        if (ImGuiMenuItem($"Replace{_text}...", CutterBindGet("edit.resource.replace"), false, CmdrCommandIsEnabled("edit.resource.replace")))
        {
            CmdrCommandRun("edit.resource.replace");
        }
        
        if (ImGuiMenuItem($"Reload{_text}", CutterBindGet("edit.resource.reload"), false, CmdrCommandIsEnabled("edit.resource.reload")))
        {
            CmdrCommandRun("edit.resource.reload");
        }
        
        if (ImGuiMenuItem($"Export{_text}...", CutterBindGet("edit.resource.export"), false, CmdrCommandIsEnabled("edit.resource.export")))
        {
            CmdrCommandRun("edit.resource.export");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Preferences", CutterBindGet("edit.preferences.open")))
        {
            CmdrCommandRun("edit.preferences.open");
        }
        
        ImGuiEndMenu();
    }
    
    if (ImGuiBeginMenu("Model"))
    {
        ImGuiBeginDisabled(!AppModelIsEditable());
        
        if (ImGuiMenuItem("New Texture", CutterBindGet("texture.new")))
        {
            CmdrCommandRun("texture.new");
        }
        
        if (ImGuiMenuItem("Import Texture...", CutterBindGet("texture.import")))
        {
            CmdrCommandRun("texture.import");
        }
        
        if (ImGuiMenuItem("Export All Textures...", CutterBindGet("texture.export.all")))
        {
            CmdrCommandRun("texture.export.all");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("New Material", CutterBindGet("material.new")))
        {
            CmdrCommandRun("material.new");
        }
        
        if (ImGuiMenuItem("Import Material...", CutterBindGet("material.import")))
        {
            CmdrCommandRun("material.import");
        }
        
        if (ImGuiMenuItem("Export All Materials...", CutterBindGet("material.export.all")))
        {
            CmdrCommandRun("material.export.all");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Import Mesh...", CutterBindGet("mesh.import")))
        {
            CmdrCommandRun("mesh.import");
        }
        
        if (ImGuiMenuItem("Export All Meshes...", CutterBindGet("mesh.export.all")))
        {
            CmdrCommandRun("mesh.export.all");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Replace Armature...", CutterBindGet("armature.replace")))
        {
            CmdrCommandRun("armature.import");
        }
        
        if (ImGuiMenuItem("Export Armature...", CutterBindGet("armature.import")))
        {
            CmdrCommandRun("armature.export");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("New Locator", CutterBindGet("locator.new")))
        {
            CmdrCommandRun("locator.new");
        }
        
        if (ImGuiMenuItem("Import Locator...", CutterBindGet("locator.import")))
        {
            CmdrCommandRun("locator.import");
        }
        
        if (ImGuiMenuItem("Export All Locators...", CutterBindGet("locator.export.all")))
        {
            CmdrCommandRun("locator.export.all");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("New Game Model", CutterBindGet("gameModel.new")))
        {
            CmdrCommandRun("gameModel.new");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("New Layer", CutterBindGet("layer.new")))
        {
            CmdrCommandRun("layer.new");
        }
        
        ImGuiEndDisabled();
        ImGuiEndMenu();
    }
    
    if (ImGuiBeginMenu("Animation"))
    {
        AppPreviewMenuItems();
        
        ImGuiEndMenu();
    }
    
    if (ImGuiBeginMenu("Tools"))
    {
        if (ImGuiMenuItem("Swizzle Texture...", CutterBindGet("texture.swizzle")))
        {
            CmdrCommandRun("tools.swizzle");
        }
        
        ImGuiEndMenu();
    }
}