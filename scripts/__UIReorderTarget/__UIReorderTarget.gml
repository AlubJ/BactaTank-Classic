// Feather disable all

function __UIReorderTarget(_type, _index, _from)
{
    if (ImGuiAcceptDragDropPayload(_type, ImGuiDragDropFlags.AcceptPeekOnly) == undefined)
    {
        return -1;
    }
    
    var _top = ImGuiGetItemRectMinY();
    var _bottom = ImGuiGetItemRectMaxY();
    var _upper = (ImGuiGetMousePosY() < (_top + _bottom) * 0.5);
    var _insert = _upper ? _index : _index + 1;
    
    UIDropHighlightLine(ImGuiGetItemRectMinX(), ImGuiGetItemRectMaxX(), _upper ? _top : _bottom);
    
    return (_from < _insert) ? _insert - 1 : _insert;
}