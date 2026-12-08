// Feather disable all

function UIDropTarget(_id, _priority = 0, _data = undefined, _x1 = ImGuiGetItemRectMinX(), _y1 = ImGuiGetItemRectMinY(), _x2 = ImGuiGetItemRectMaxX(), _y2 = ImGuiGetItemRectMaxY())
{
    static _state = __UIDropState();
    
    with (_state)
    {
        if ((hovering || dropped) && _priority >= candidatePriority && point_in_rectangle(x, y, _x1, _y1, _x2, _y2))
        {
            candidate = _id;
            candidatePriority = _priority;
            candidateData = _data;
        }
        
        if (delivery != undefined && delivery.id == _id)
        {
            var _delivery = delivery;
            delivery = undefined;
            return _delivery;
        }
    }
    
    return undefined;
}