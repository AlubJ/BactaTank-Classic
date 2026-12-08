// Feather disable all

function UIModalAcceptPressed()
{
    return UIModalKeyPressed(ImGuiKey.Enter) || UIModalKeyPressed(ImGuiKey.KeypadEnter);
}