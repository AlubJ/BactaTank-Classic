function __UIHelpMenu()
{
    if (ImGuiBeginMenu("Help"))
    {
        ImGuiMenuItem("Documentation");
        
        ImGuiSeparator();
        
        ImGuiMenuItem("Report a Bug");
        
        if (ImGuiMenuItem("About"))
        {
            UIModalOpen("modal.about");
        }
        
        ImGuiSeparator();
        
        ImGuiMenuItem("Support Me");
        
        ImGuiEndMenu();
    }
}