function AppAboutModal() : UIModal() constructor
{
    __aboutText = StashFileGet("text.about");
    __bactaLogo = StashFileGet("image.logo");
    __bactaLogoText = StashFileGet("image.logoText");
    __bactaLogoWidth = sprite_get_width(__bactaLogo) + sprite_get_width(__bactaLogoText);
    __softwareVersion = $"App: {APP_VERSION} | Bacta: v{BACTA_VERSION} | UI: v{UI_VERSION}";
    __softwareVersionWidth = 0;
    
    __libraryText = __AppGetLibraries();
    
    __buttonWidth = 100;
    var _buttonCount = 3;
    var _buttonSpacing = 8;
    
    __totalButtonsWidth = __buttonWidth * _buttonCount + _buttonSpacing * (_buttonCount - 1);
    
    static init = function()
    {
        __softwareVersionWidth = ImGuiCalcTextWidth(__softwareVersion);
    }
    
    static render = function(_width, _height)
    {
        UIAlignCenter(__bactaLogoWidth);
        ImGuiImage(__bactaLogo, 0);
        ImGuiSameLine();
        ImGuiImage(__bactaLogoText, 0);
        
        UIAlignCenter(__softwareVersionWidth);
        ImGuiText(__softwareVersion);
        
        ImGuiSpacing();
        
        if (ImGuiBeginTabBar("##AboutTabs"))
        {
            if (ImGuiBeginTabItem("About"))
            {
                if (ImGuiBeginChild("AboutText", 0, -32, ImGuiChildFlags.Border))
                {
                    ImGuiTextWrapped(__aboutText);
                }
                
                ImGuiEndChild();
                
                ImGuiEndTabItem();
            }
            
            if (ImGuiBeginTabItem("Libraries"))
            {
                if (ImGuiBeginChild("LibrariesText", 0, -32, ImGuiChildFlags.Border))
                {
                    ImGuiTextWrapped(__libraryText);
                }
                
                ImGuiEndChild();
                
                ImGuiEndTabItem();
            }
            
            ImGuiEndTabBar();
        }
        
        ImGuiSpacing();
        
        UIAlignCenter(__totalButtonsWidth);
        
        if (ImGuiButton("GitHub", __buttonWidth))
        {
            url_open("https://github.com/AlubJ/BactaTank-Classic");
        }
        ImGuiSameLine();
        
        if (ImGuiButton("Documentation", __buttonWidth))
        {
            url_open("https://docs.alub.dev/BactaTank-Classic/");
        }
        ImGuiSameLine();
        
        if (ImGuiButton("License", __buttonWidth))
        {
            url_open("https://github.com/AlubJ/BactaTank-Classic/blob/main/LICENSE");
        }
        
        if (UIModalAcceptPressed() || UIModalCancelPressed())
        {
            UIModalClose(true);
        }
    }
}