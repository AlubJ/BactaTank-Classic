// Feather disable all

function UIModalKeyPressed(_key)
{
    if (!UIModalIsTop())
    {
        return false;
    }
    
    if (ImGuiIsWindowAppearing() || ImGuiIsAnyItemActive())
    {
        return false;
    }
    
    return ImGuiIsKeyPressed(_key, false);
}