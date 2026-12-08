// Feather disable all

function UIWindowCanTakeKeyboard()
{
    return !UIModalIsOpen() && !ImGuiIsAnyItemActive() && ImGuiIsWindowFocused(ImGuiFocusedFlags.RootAndChildWindows);
}