// Feather disable all

function UILayoutConsumeChanged()
{
    if (!ImGuiWantSaveIniSettings())
    {
        return false;
    }
    
    ImGuiWantSaveIniSettings(false);
    return true;
}