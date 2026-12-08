function AppExportModelModal() : UIModal() constructor
{
    __exportFile = "";
    __exportVersion = BACTA_NU20_FORMAT_2;
    __exportVersions = ["", "Version 1 (TFTG)", "Version 2 (TCS)", "", "Version 4 (LIJ1, LB1)"];
    
    static init = function ()
    {
        var _target = BactaModelGetExportPath();
        var _path = BactaModelGetPath();
        
        __exportFile = (_target != "") ? _target : ((_path != "") ? filename_change_ext(_path, ".ghg") : "");
        __exportVersion = max(BactaModelGetVersion(), BACTA_NU20_FORMAT_1);
    }
    
    static render = function (_width, _height)
    {
        ImGuiSetNextWindowSizeConstraints(0, 0, 1000000, PaneGetHeight() * 0.5);
        
        if (ImGuiBeginChild("Export Model", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY))
        {
            UIFormBegin(120);
            __exportFile = UIRowFile("Export File", __exportFile, UI_FILE_MODE_SAVE, [ "ghg" ], "model", "Export Model");
            __exportVersion = UIRowCombo("Export Version", __exportVersion, __exportVersions, 2);
            UIFormEnd();
        }
        
        ImGuiEndChild();
        ImGuiSpacing();
        
        var _buttonWidth = 100;
        var _buttonSpacing = 8;
        var _ready = (__exportFile != "");
        
        UIAlignCenter(_buttonWidth * 2 + _buttonSpacing);
        
        ImGuiBeginDisabled(!_ready);
        
        if (ImGuiButton("Export", _buttonWidth) || UIModalAcceptPressed())
        {
            var _path = __exportFile;
            
            if (string_lower(StashFilenameExt(_path)) != ".ghg")
            {
                _path += ".ghg";
            }
            
            UIModalClose();
            AppModelExport(_path, __exportVersion);
        }
        
        ImGuiEndDisabled();
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (ImGuiButton("Cancel", _buttonWidth) || UIModalCancelPressed())
        {
            UIModalClose();
        }
    }
}