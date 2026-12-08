// Feather disable all

function UIListItemEnd()
{
    static _state = __UIListState();
    
    ImGuiEndChild();
    
    if (ImGuiBeginDragDropTarget())
    {
        if (_state.dragList == _state.list && ImGuiGetDragDropPayloadType() == "UIListItem")
        {
            var _to = __UIReorderTarget("UIListItem", _state.index, _state.dragIndex);
            
            if (_to >= 0)
            {
                _state.dragTarget = _to;
                _state.dragTargetFrame = ImGuiGetFrameCount();
                
                if (ImGuiAcceptDragDropPayload("UIListItem", ImGuiDragDropFlags.AcceptNoDrawDefaultRect) != undefined && _to != _state.dragIndex)
                {
                    _state.reorder = { from: _state.dragIndex, to: _to };
                }
            }
        }
        
        ImGuiEndDragDropTarget();
    }
    
    ImGuiPopID();
}