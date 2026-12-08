// Feather disable all

function UIDropHighlightLine(_x1, _x2, _y)
{
    ImGuiDrawListAddLine(ImGuiGetForegroundDrawList(), _x1, _y, _x2, _y, ImGuiGetStyleColor(ImGuiCol.DragDropTarget), 2);
}