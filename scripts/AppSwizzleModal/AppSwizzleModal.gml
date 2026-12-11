// Feather disable all

function AppSwizzleModal() : UIModal() constructor
{
    __file = "";
    __mode = 0;
    
    static __modes = [
        { name: "DX11 Normal Map to Tt Games",      from: "RGBA", to: "AgBR" },
        { name: "OpenGL Normal Map to Tt Games",    from: "RGBA", to: "AGBR" },
        { name: "DX11 Normal Map to OpenGL",        from: "RGBA", to: "RgBA" },
    ];
    
    static __modeItems = undefined;
    
    if (__modeItems == undefined)
    {
        __modeItems = [  ];
        
        var _i = 0;
        repeat (array_length(__modes))
        {
            array_push(__modeItems, $"{__modes[_i].name} ({__modes[_i].from} - {__modes[_i].to})");
            _i++;
        }
    }
    
    static init = function ()
    {
        __file = "";
    }
    
    static render = function (_width, _height)
    {
        if (ImGuiBeginChild("Swizzle Texture", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY))
        {
            UIFormBegin(120);
            __file = UIRowFile("Image", __file, UI_FILE_MODE_OPEN, [ "png", "dds" ], undefined, "Select Image");
            __mode = UIRowCombo("Swizzle", __mode, __modeItems);
            UIFormEnd();
        }
        
        ImGuiEndChild();
        ImGuiSpacing();
        
        var _buttonWidth = 100;
        var _buttonSpacing = 8;
        var _ready = file_exists(__file);
        
        UIAlignCenter(_buttonWidth * 2 + _buttonSpacing);
        
        ImGuiBeginDisabled(!_ready);
        
        if (ImGuiButton("Swizzle", _buttonWidth) || UIModalAcceptPressed())
        {
            var _extension = StashFilenameExt(__file);
            var _filters = (_extension == ".dds") ? [ "dds", "png" ] : [ "png", "dds" ];
            var _name = filename_change_ext(filename_name(__file), "") + "_swizzled" + _extension;
            var _path = StashDialogSave("Save Swizzled Image", _filters, _name, filename_path(__file));
            
            if (_path != "")
            {
                if (StashFilenameExt(_path) != ".png" && StashFilenameExt(_path) != ".dds")
                {
                    _path += _extension;
                }
                
                var _mode = __modes[__mode];
                
                UIModalClose();
                AppTextureSwizzle(__file, _path, _mode.from, _mode.to);
            }
        }
        
        ImGuiEndDisabled();
        
        ImGuiSameLine(0, _buttonSpacing);
        
        if (ImGuiButton("Cancel", _buttonWidth) || UIModalCancelPressed())
        {
            UIModalClose();
        }
    }
}