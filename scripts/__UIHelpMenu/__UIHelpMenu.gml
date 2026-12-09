function __UIHelpMenu()
{
    if (ImGuiBeginMenu("Help"))
    {
        if (ImGuiMenuItem("Documentation"))
        {
            url_open("https://docs.alub.dev/BactaTank-Classic/2027.0/");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Report a Bug"))
        {
            url_open("https://github.com/AlubJ/BactaTank-Classic/issues");
        }
        
        if (ImGuiMenuItem("About"))
        {
            UIModalOpen("modal.about");
        }
        
        ImGuiSeparator();
        
        if (ImGuiMenuItem("Support Me"))
        {
            url_open("https://ko-fi.com/Y8Y219SKRX");
        }
        
        ImGuiEndMenu();
    }
}