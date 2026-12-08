// Feather disable all

function UIWindowCanTakeMouse()
{
    return !UIModalIsOpen() && !ImGuiIsAnyItemActive() && ImGuiIsWindowHovered(ImGuiHoveredFlags.RootAndChildWindows);
}