// Feather disable all

function UIDropHighlightRect(_x1, _y1, _x2, _y2)
{
    ImGuiDrawListAddRect(ImGuiGetForegroundDrawList(), _x1, _y1, _x2, _y2, ImGuiGetStyleColor(ImGuiCol.DragDropTarget), 0, ImDrawFlags.None, 2);
}