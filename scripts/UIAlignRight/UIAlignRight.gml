// Feather disable all

function UIAlignRight(_width)
{
    ImGuiSetCursorPosX(ImGuiGetCursorPosX() + max(0, ImGuiGetContentRegionAvailX() - _width));
}