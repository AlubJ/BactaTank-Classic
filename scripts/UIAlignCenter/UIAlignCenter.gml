// Feather disable all

function UIAlignCenter(_width)
{
    ImGuiSetCursorPosX(ImGuiGetCursorPosX() + max(0, (ImGuiGetContentRegionAvailX() - _width) * 0.5));
}