function AppModelAttributeContextMenu() : UIContextMenu() constructor
{
    __source = undefined;
    __context = "";
    __type = "";
    __index = -1;
    
    static init = function (_source)
    {
        __source = _source;
        __context = AppSelectionGetContext();
        __type = AppSelectionGetType();
        __index = AppSelectionGetIndex();
    }
    
    static render = function ()
    {
        if (__source != undefined)
        {
            switch (__source)
            {
                case "texture":
                    ImGuiTextDisabled($"Textures");
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("New Texture", CutterBindGet("texture.new")))
                    {
                        CmdrCommandRun("texture.new");
                    }
                    
                    if (ImGuiMenuItem("Import Texture...", CutterBindGet("texture.import")))
                    {
                        CmdrCommandRun("texture.import");
                    }
                    
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Export all Textures...", CutterBindGet("texture.export.all")))
                    {
                        CmdrCommandRun("texture.export.all");
                    }
                    
                    break;
                case "material":
                    ImGuiTextDisabled($"Materials");
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("New Material", CutterBindGet("material.new")))
                    {
                        CmdrCommandRun("material.new");
                    }
                    
                    if (ImGuiMenuItem("Import Material...", CutterBindGet("material.import")))
                    {
                        CmdrCommandRun("material.import");
                    }
                    
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Export All Materials...", CutterBindGet("material.export.all")))
                    {
                        CmdrCommandRun("material.export.all");
                    }
                    
                    break;
                case "mesh":
                    ImGuiTextDisabled("Meshes");
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Import Mesh...", CutterBindGet("mesh.import")))
                    {
                        CmdrCommandRun("mesh.import");
                    }
                    
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Export All Meshes...", CutterBindGet("mesh.export.all")))
                    {
                        CmdrCommandRun("mesh.export.all");
                    }
                    
                    break;
                case "bone":
                    ImGuiTextDisabled("Bones");
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Replace Armature...", CutterBindGet("armature.import")))
                    {
                        CmdrCommandRun("armature.import");
                    }
                    
                    if (ImGuiMenuItem("Export Armature...", CutterBindGet("armature.export")))
                    {
                        CmdrCommandRun("armature.export");
                    }
                    
                    break;
                case "locator":
                    ImGuiTextDisabled("Locators");
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("New Locator", CutterBindGet("locator.new")))
                    {
                        CmdrCommandRun("locator.new");
                    }
                    
                    if (ImGuiMenuItem("Import Locators...", CutterBindGet("locator.import")))
                    {
                        CmdrCommandRun("locator.import");
                    }
                    
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Export All Locators...", CutterBindGet("locator.export.all")))
                    {
                        CmdrCommandRun("locator.export.all");
                    }
                    
                    break;
                case "gameModel":
                    ImGuiTextDisabled("Game Models");
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("New Game Model", CutterBindGet("gameModel.new")))
                    {
                        CmdrCommandRun("gameModel.new");
                    }
                    
                    break;
                case "layer":
                    ImGuiTextDisabled("Layers");
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("New Layer", CutterBindGet("layer.new")))
                    {
                        CmdrCommandRun("layer.new");
                    }
                    
                    break;
            }
        }
        else if (AppSelectionCount() > 1)
        {
            var _label = AppSelectionLabel();
            
            ImGuiTextDisabled($"{_label} selected");
            ImGuiSpacing();
            ImGuiSeparator();
            
            if (ImGuiMenuItem($"Remove {_label}", CutterBindGet("edit.resource.remove")))
            {
                CmdrCommandRun("edit.resource.remove");
            }
            
            if (AppResourceHasAction(__type, "export") && ImGuiMenuItem($"Export {_label}...", CutterBindGet("edit.resource.export")))
            {
                CmdrCommandRun("edit.resource.export");
            }
        }
        else
        {
            switch (__type)
            {
                case "texture":
                    var _name = BactaModelGet().GetTexture(__index).name;
                    ImGuiTextDisabled(_name);
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem($"Duplicate Texture", CutterBindGet("edit.resource.duplicate")))
                    {
                        CmdrCommandRun("edit.resource.duplicate");
                    }
                    
                    if (ImGuiMenuItem($"Remove Texture", CutterBindGet("edit.resource.remove")))
                    {
                        CmdrCommandRun("edit.resource.remove");
                    }
                    
                    ImGuiSeparator();
                    
                    ImGuiMenuItem("Edit Texture...");
                    
                    if (ImGuiMenuItem($"Replace Texture...", CutterBindGet("edit.resource.replace")))
                    {
                        CmdrCommandRun("edit.resource.replace");
                    }
                    
                    if (ImGuiMenuItem("Reload Texture", CutterBindGet("edit.resource.reload"), false, AppResourceGetPath("texture", __index) != ""))
                    {
                        CmdrCommandRun("edit.resource.reload");
                    }
                    
                    if (ImGuiMenuItem($"Export Texture..", CutterBindGet("edit.resource.export")))
                    {
                        CmdrCommandRun("edit.resource.export");
                    }
                    break;
                    
                case "material":
                    var _name = BactaModelGet().GetMaterial(__index).name;
                    ImGuiTextDisabled(_name);
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem($"Duplicate Material", CutterBindGet("edit.resource.duplicate")))
                    {
                        CmdrCommandRun("edit.resource.duplicate");
                    }
                    
                    if (ImGuiMenuItem($"Remove Material", CutterBindGet("edit.resource.remove")))
                    {
                        CmdrCommandRun("edit.resource.remove");
                    }
                    
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem($"Replace Material...", CutterBindGet("edit.resource.replace")))
                    {
                        CmdrCommandRun("edit.resource.replace");
                    }
                    
                    if (ImGuiMenuItem("Reload Material", CutterBindGet("edit.resource.reload"), false, AppResourceGetPath("material", __index) != ""))
                    {
                        CmdrCommandRun("edit.resource.reload");
                    }
                    
                    if (ImGuiMenuItem($"Export Material...", CutterBindGet("edit.resource.export")))
                    {
                        CmdrCommandRun("edit.resource.export");
                    }
                    break;
                case "mesh":
                    var _name = BactaModelGet().GetMesh(__index).name;
                    ImGuiTextDisabled(_name);
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Duplicate Mesh", CutterBindGet("edit.resource.duplicate")))
                    {
                        CmdrCommandRun("edit.resource.duplicate");
                    }
                    
                    if (ImGuiMenuItem("Remove Mesh", CutterBindGet("edit.resource.remove")))
                    {
                        CmdrCommandRun("edit.resource.remove");
                    }
                    
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Replace Mesh...", CutterBindGet("edit.resource.replace")))
                    {
                        CmdrCommandRun("edit.resource.replace");
                    }
                    
                    if (ImGuiMenuItem("Reload Mesh", CutterBindGet("edit.resource.reload"), false, AppResourceGetPath("mesh", __index) != ""))
                    {
                        CmdrCommandRun("edit.resource.reload");
                    }
                    
                    if (ImGuiMenuItem("Export Mesh...", CutterBindGet("edit.resource.export")))
                    {
                        CmdrCommandRun("edit.resource.export");
                    }
                    
                    break;
                case "bone":
                    UIContextMenuClose();
                    break;
                    
                case "locator":
                    var _name = BactaModelGet().GetLocator(__index).name;
                    ImGuiTextDisabled(_name);
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Duplicate Locator", CutterBindGet("edit.resource.duplicate")))
                    {
                        CmdrCommandRun("edit.resource.duplicate");
                    }
                    
                    if (ImGuiMenuItem("Remove Locator", CutterBindGet("edit.resource.remove")))
                    {
                        CmdrCommandRun("edit.resource.remove");
                    }
                    
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Replace Locator...", CutterBindGet("edit.resource.replace")))
                    {
                        CmdrCommandRun("edit.resource.replace");
                    }
                    
                    if (ImGuiMenuItem("Reload Locator", CutterBindGet("edit.resource.reload"), false, AppResourceGetPath("locator", __index) != ""))
                    {
                        CmdrCommandRun("edit.resource.reload");
                    }
                    
                    if (ImGuiMenuItem("Export Locator...", CutterBindGet("edit.resource.export")))
                    {
                        CmdrCommandRun("edit.resource.export");
                    }
                    break;
                    
                case "gameModel":
                    var _name = BactaModelGet().GetGameModel(__index).name;
                    ImGuiTextDisabled(_name);
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Duplicate Game Model", CutterBindGet("edit.resource.duplicate")))
                    {
                        CmdrCommandRun("edit.resource.duplicate");
                    }
                    
                    if (ImGuiMenuItem("Remove Game Model", CutterBindGet("edit.resource.remove")))
                    {
                        CmdrCommandRun("edit.resource.remove");
                    }
                    break;
                    
                case "layer":
                    var _name = BactaModelGet().GetLayer(__index).name;
                    ImGuiTextDisabled(_name);
                    ImGuiSpacing();
                    ImGuiSeparator();
                    
                    if (ImGuiMenuItem("Remove Layer", CutterBindGet("edit.resource.remove")))
                    {
                        CmdrCommandRun("edit.resource.remove");
                    }
                    break;
            }
        }
    }
}