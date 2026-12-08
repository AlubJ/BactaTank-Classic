// Feather disable all

function UIListItemBegin(_index, _title)
{
    static _state = __UIListState();
    static __padding = [ 4, 3 ];
    
    _state.index = _index;
    
    ImGuiPushID(_index);
    ImGuiBeginChild("item", 0, 0, ImGuiChildFlags.Border | ImGuiChildFlags.AutoResizeY);
    
    var _closeWidth = sprite_get_width(UIIconGet("icon.close")) + __UIStyleVec("FramePadding", __padding)[0] * 2;
    var _spacing = 4;
    var _headerWidth = max(1, ImGuiGetContentRegionAvailX() - _closeWidth - _spacing);
    var _headerHeight = ImGuiGetFrameHeight();
    var _x = ImGuiGetCursorPosX();
    var _y = ImGuiGetCursorPosY();
    
    ImGuiInvisibleButton("header", _headerWidth, _headerHeight);
    
    if (ImGuiIsItemHovered() || ImGuiIsItemActive())
    {
        UICursorSetFrame(cr_size_all);
    }
    
    if (ImGuiBeginDragDropSource())
    {
        _state.dragList = _state.list;
        _state.dragIndex = _index;
        ImGuiSetDragDropPayload("UIListItem", true);
        
        var _target = (_state.dragTargetFrame >= ImGuiGetFrameCount() - 1) ? _state.dragTarget : -1;
        
        if (_target >= 0 && _target != _index)
        {
            ImGuiText($"Move {_title} to {_target}");
        }
        else
        {
            ImGuiText($"Move {_title}");
        }
        
        ImGuiEndDragDropSource();
    }
    
    ImGuiSetCursorPos(_x, _y);
    ImGuiAlignTextToFramePadding();
    ImGuiTextDisabled(_title);
    
    ImGuiSetCursorPos(_x + _headerWidth + _spacing, _y);
    
    if (UIIconButton("remove", "icon.close", "Remove"))
    {
        _state.removed = _index;
    }
    
    ImGuiSeparator();
    ImGuiSpacing();
}