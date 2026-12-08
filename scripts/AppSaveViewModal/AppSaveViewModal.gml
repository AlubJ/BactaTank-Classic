function AppSaveViewModal() : UIModal() constructor
{
    static __antiAliasingNames = [ "Off", "2x", "4x", "8x" ];
    static __antiAliasingValues = [ 0, 2, 4, 8 ];
    
    __file = "";
    __width = 512;
    __height = 512;
    __antiAliasing = 0;
    
    static init = function ()
    {
        var _viewport = UIWindowGet("context.model", "window.viewport");
        
        __file = filename_path(BactaModelGetPath()) + "viewport.png";
        
        if (_viewport != undefined && _viewport.__initialised)
        {
            var _size = _viewport.GetViewSize();
            
            __width = clamp(_size[0], 16, 4096);
            __height = clamp(_size[1], 16, 4096);
        }
    }
    
    static render = function (_width, _height)
    {
        ImGuiSetNextWindowSizeConstraints(0, 0, 1000000, PaneGetHeight() * 0.5);
        
        if (ImGuiBeginChild("Save View", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY))
        {
            UIFormBegin(140);
            __file = UIRowFile("File", __file, UI_FILE_MODE_SAVE, [ "png" ], undefined, "Save View");
            __width = clamp(UIRowInt("Width", __width, 1, 16, 4096, "%d px"), 16, 4096);
            __height = clamp(UIRowInt("Height", __height, 1, 16, 4096, "%d px"), 16, 4096);
            __antiAliasing = UIRowCombo("Anti-Aliasing", __antiAliasing, __antiAliasingNames, 0);
            UIFormEnd();
        }
        
        ImGuiEndChild();
        ImGuiSpacing();
        
        var _buttonWidth = 100;
        var _buttonSpacing = 8;
        
        UIAlignCenter(_buttonWidth * 2 + _buttonSpacing);
        
        ImGuiBeginDisabled(__file == "");
        
        if (ImGuiButton("Save", _buttonWidth) || UIModalAcceptPressed())
        {
            var _path = __file;
            
            if (string_lower(StashFilenameExt(_path)) != ".png")
            {
                _path += ".png";
            }
            
            var _settings = {
                path: _path,
                width: __width,
                height: __height,
                antiAliasing: __antiAliasingValues[__antiAliasing],
            };
            
            UIModalClose();
            AppViewportSaveImage(_settings);
        }
        
        ImGuiEndDisabled();
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (ImGuiButton("Cancel", _buttonWidth) || UIModalCancelPressed())
        {
            UIModalClose();
        }
    }
}