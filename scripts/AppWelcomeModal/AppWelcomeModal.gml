function AppWelcomeModal() : UIModal() constructor
{
    __selectedIndex = -1;
    
    static init = function ()
    {
        __selectedIndex = -1;
    }
    
    static render = function (_width, _height)
    {
        var _recent = AppRecentFilesGetAll();
        var _open = undefined;
        
        UIHeader("Welcome to BactaTank Classic", fa_center);
        
        ImGuiText("Recent files");
        ImGuiSpacing();
        
        if (ImGuiBeginChild("RecentFiles", 0, -32, ImGuiChildFlags.Border))
        {
            if (array_length(_recent) == 0)
            {
                ImGuiTextDisabled("No recent files.");
            }
            else if (ImGuiBeginTable("Recent Files", 3, ImGuiTableFlags.ScrollY, 0, 0))
            {
                ImGuiTableSetupScrollFreeze(0, 1);
                
                ImGuiTableSetupColumn(" File", ImGuiTableColumnFlags.WidthStretch, 0.3);
                ImGuiTableSetupColumn("Path", ImGuiTableColumnFlags.WidthStretch, 0.5);
                ImGuiTableSetupColumn("Type", ImGuiTableColumnFlags.WidthStretch, 0.2);
                ImGuiTableHeadersRow();
                
                var _i = 0;
                repeat (array_length(_recent))
                {
                    var _path = _recent[_i];
                    
                    ImGuiTableNextRow();
                    ImGuiTableSetColumnIndex(0);
                    
                    if (ImGuiSelectable($" {StashFilenameName(_path)}##{_i}", _i == __selectedIndex, ImGuiSelectableFlags.SpanAllColumns | ImGuiSelectableFlags.AllowDoubleClick))
                    {
                        __selectedIndex = _i;
                        
                        if (ImGuiIsMouseDoubleClicked(ImGuiMouseButton.Left))
                        {
                            _open = _path;
                        }
                    }
                    
                    UITooltip(_path);
                    
                    ImGuiTableSetColumnIndex(1);
                    ImGuiText(filename_dir(_path));
                    
                    ImGuiTableSetColumnIndex(2);
                    ImGuiText(AppFileGetTypeName(_path));
                    
                    _i++;
                }
                
                ImGuiEndTable();
            }
        }
        
        ImGuiEndChild();
        
        ImGuiSpacing();
        
        var _buttonWidth = 100;
        var _buttonCount = 2;
        var _buttonSpacing = 8;
        
        UIAlignCenter(_buttonWidth * _buttonCount + _buttonSpacing * (_buttonCount - 1));
        
        if (ImGuiButton("New Model", _buttonWidth))
        {
            CmdrCommandRun("file.new");
        }
        
        ImGuiSameLine();
        
        if (ImGuiButton("Open Model", _buttonWidth))
        {
            var _path = StashDialogOpen("Import or Open a model", [ "bmodel", "ghg", "gsc" ]);
            
            if (_path != "")
            {
                if (StashFilenameExt(_path) == ".ghg" || StashFilenameExt(_path) == ".gsc")
                {
                    CmdrCommandRun("file.import", [ _path ]);
                }
                else if (StashFilenameExt(_path) == ".bmodel")
                {
                    CmdrCommandRun("file.open", [ _path ]);
                }
                else
                {
                    UIMessage("Couldn't import model", "Model file passed in is not a GHG, GSC or bmodel file.");
                }
            }
        }
        
        if (UIModalAcceptPressed() && __selectedIndex >= 0 && __selectedIndex < array_length(_recent))
        {
            _open = _recent[__selectedIndex];
        }
        
        if (_open != undefined)
        {
            if (StashFilenameExt(_open) == ".ghg" || StashFilenameExt(_open) == ".gsc")
            {
                CmdrCommandRun("file.import", [ _open ]);
            }
            else if (StashFilenameExt(_open) == ".bmodel")
            {
                CmdrCommandRun("file.open", [ _open ]);
            }
            else
            {
                UIMessage("Couldn't import model", "Model file passed in is not a GHG, GSC or bmodel file.");
            }
        }
    }
}