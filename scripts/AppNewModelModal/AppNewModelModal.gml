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
        
        UIHeader("Create a new model from template", fa_center);
        
        if (ImGuiBeginChild("Templates", 0, -32, ImGuiChildFlags.Border))
        {
            if (_count == 0)
            {
                ImGuiTextDisabled("No templates found.");
            }
            else if (ImGuiBeginTable("Templates", 1, ImGuiTableFlags.ScrollY, 0, 0))
            {
                ImGuiTableSetupScrollFreeze(0, 1);
                
                ImGuiTableSetupColumn(" Template");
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
            CmdrCommandRun("file.new", [ _create ]);
        }
    }
}