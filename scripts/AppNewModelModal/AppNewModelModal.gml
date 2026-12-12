function AppNewModelModal() : UIModal() constructor
{
    __selectedIndex = -1;
    
    static init = function ()
    {
        AppTemplatesLoad();
        __selectedIndex = -1;
    }
    
    static render = function (_width, _height)
    {
        var _templates = AppTemplatesGetAll();
        var _count = array_length(_templates);
        var _create = undefined;
        
        var _textWidth = ImGuiCalcTextWidth("Create a new model from template");
        
        UIAlignCenter(_textWidth);
        ImGuiText("Create a new model from template");
        ImGuiSameLine();
        
        UIAlignRight(44);
        if (UIIconButton("open.templates.folder", "icon.folder", "Open templates folder"))
        {
            var _directory = string_replace_all(StashDirectoryGet("templates"), "/", "\\");
            LaunchProcessStart("explorer", [ _directory ]);
        }
        
        ImGuiSameLine(0, 4);
        
        if (UIIconButton("reload.templates.folder", "icon.reload", "Reload templates folder"))
        {
            AppTemplatesLoad();
        }
        
        if (ImGuiBeginChild("Templates", 0, -32, ImGuiChildFlags.Border))
        {
            if (_count == 0)
            {
                ImGuiTextDisabled("No templates found.");
            }
            else if (ImGuiBeginTable("Templates", 2, ImGuiTableFlags.ScrollY, 0, 0))
            {
                ImGuiTableSetupScrollFreeze(0, 1);
                
                ImGuiTableSetupColumn(" Template", ImGuiTableColumnFlags.WidthStretch, 0.8);
                ImGuiTableSetupColumn("Type", ImGuiTableColumnFlags.WidthStretch, 0.2);
                ImGuiTableHeadersRow();
                
                var _i = 0;
                repeat (_count)
                {
                    ImGuiTableNextRow();
                    ImGuiTableSetColumnIndex(0);
                    
                    if (ImGuiSelectable($" {filename_change_ext(StashFilenameName(_templates[_i]), "")}##{_i}", _i == __selectedIndex, ImGuiSelectableFlags.SpanAllColumns | ImGuiSelectableFlags.AllowDoubleClick))
                    {
                        __selectedIndex = _i;
                        
                        if (ImGuiIsMouseDoubleClicked(ImGuiMouseButton.Left))
                        {
                            _create = _templates[_i];
                        }
                    }
                    
                    ImGuiTableSetColumnIndex(1);
                    ImGuiText(AppFileGetTypeName(_templates[_i]));
                    
                    _i++;
                }
                
                ImGuiEndTable();
            }
        }
        
        ImGuiEndChild();
        
        ImGuiSpacing();
        
        var _buttonWidth = 100;
        var _valid = (__selectedIndex >= 0 && __selectedIndex < _count);
        
        UIAlignCenter(_buttonWidth * 2 + 8);
        
        ImGuiBeginDisabled(!_valid);
        
        if (ImGuiButton("Create", _buttonWidth) || (_valid && UIModalAcceptPressed()))
        {
            _create = _templates[__selectedIndex];
        }
        
        ImGuiEndDisabled();
        ImGuiSameLine();
        
        if (ImGuiButton("Cancel", _buttonWidth) || UIModalCancelPressed())
        {
            UIModalClose();
        }
        
        if (_create != undefined)
        {
            if (StashFilenameExt(_create) == ".ghg")
            {
                AppModelImport(_create, true);
            }
            else
            {
                AppModelLoad(_create, true, false);
            }
        }
    }
}