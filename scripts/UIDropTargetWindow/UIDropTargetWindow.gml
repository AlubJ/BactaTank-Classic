// Feather disable all

function UIDropTargetWindow(_id, _priority = 0, _data = undefined)
{
    var _x1 = ImGuiGetWindowPosX();
    var _y1 = ImGuiGetWindowPosY();
    var _x2 = _x1 + ImGuiGetWindowWidth();
    var _y2 = _y1 + ImGuiGetWindowHeight();
    
    if (UIDropIsTarget(_id))
    {
        UIDropHighlightRect(_x1 + 1, _y1 + 1, _x2 - 1, _y2 - 1);
    }
    
    return UIDropTarget(_id, _priority, _data, _x1, _y1, _x2, _y2);
}