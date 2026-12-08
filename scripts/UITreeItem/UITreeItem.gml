// Feather disable all

function UITreeItem(_index, _label, _icon = undefined, _mode = UI_TREE_ICON_NONE, _value = false, _selected = false, _iconTooltip = "", _height = 0)
{
    static _state = __UITreeState();
    static _result = { clicked: false, doubleClicked: false, rightClicked: false, iconClicked: false, iconValue: false };
    
    _result.iconClicked = false;
    _result.iconValue = _value;
    
    ImGuiPushID(_index);
    
    var _sprite = (_icon != undefined) ? UIIconGet(_icon) : undefined;
    var _iconW = (_sprite != undefined) ? sprite_get_width(_sprite) : 0;
    var _iconH = (_sprite != undefined) ? sprite_get_height(_sprite) : 0;
    
    var _rowHeight = _height;
    if (_rowHeight <= 0) _rowHeight = _state.itemHeight;
    if (_rowHeight <= 0) _rowHeight = max(ImGuiGetFrameHeight(), _iconH);
    
    var _pad = 6;
    var _x = ImGuiGetCursorPosX();
    var _y = ImGuiGetCursorPosY();
    var _screenX = ImGuiGetCursorScreenPosX();
    var _screenY = ImGuiGetCursorScreenPosY();
    
    ImGuiSetCursorPosX(ImGuiGetCursorStartPosX());
    var _pressed = ImGuiSelectable("##row", _selected, ImGuiSelectableFlags.AllowDoubleClick, 0, _rowHeight);
    var _hovered = ImGuiIsItemHovered();
    var _rightClicked = ImGuiIsItemClicked(ImGuiMouseButton.Right);
    
    if (_state.group != undefined && UIDropIsActive())
    {
        var _top = ImGuiGetItemRectMinY();
        var _bottom = ImGuiGetItemRectMaxY();
        
        if (point_in_rectangle(__UIDropState().x, __UIDropState().y, ImGuiGetItemRectMinX(), _top, ImGuiGetItemRectMaxX(), _bottom))
        {
            var _upper = (__UIDropState().y < (_top + _bottom) * 0.5);
            
            _state.dropInsert = _upper ? _index : _index + 1;
            _state.dropLineY = _upper ? _top : _bottom;
        }
    }
    
    if (_state.group != undefined && _state.allowDrag)
    {
        if (ImGuiBeginDragDropSource())
        {
            _state.dragGroup = _state.group;
            _state.dragIndex = _index;
            ImGuiSetDragDropPayload("UITreeItem", true);
            
            var _target = (_state.dragTargetFrame >= ImGuiGetFrameCount() - 1) ? _state.dragTarget : -1;
            
            if (_target >= 0 && _target != _index)
            {
                ImGuiText($"Move {_label} to {_target}");
            }
            else
            {
                ImGuiText($"Move {_label}");
            }
            
            ImGuiEndDragDropSource();
        }
        
        if (ImGuiBeginDragDropTarget())
        {
            if (_state.dragGroup == _state.group && ImGuiGetDragDropPayloadType() == "UITreeItem")
            {
                var _to = __UIReorderTarget("UITreeItem", _index, _state.dragIndex);
                
                if (_to >= 0)
                {
                    _state.dragTarget = _to;
                    _state.dragTargetFrame = ImGuiGetFrameCount();
                    
                    if (ImGuiAcceptDragDropPayload("UITreeItem", ImGuiDragDropFlags.AcceptNoDrawDefaultRect) != undefined && _to != _state.dragIndex)
                    {
                        _state.reorder = { from: _state.dragIndex, to: _to };
                    }
                }
            }
            
            ImGuiEndDragDropTarget();
        }
    }
    
    var _overIcon = false;
    
    if (_sprite != undefined && _mode != UI_TREE_ICON_NONE && _hovered)
    {
        var _left = _screenX + _pad;
        var _top = _screenY + (_rowHeight - _iconH) * 0.5;
        _overIcon = point_in_rectangle(ImGuiGetMousePosX(), ImGuiGetMousePosY(), _left, _top, _left + _iconW, _top + _iconH);
    }
    
    if (_overIcon)
    {
        UITooltip(_iconTooltip);
        
        if (_pressed)
        {
            _pressed = false;
            _result.iconClicked = true;
            
            if (_mode == UI_TREE_ICON_TOGGLE)
            {
                _result.iconValue = !_value;
            }
        }
    }
    
    _result.clicked = _pressed;
    _result.rightClicked = _rightClicked;
    _result.doubleClicked = _hovered && !_overIcon && ImGuiIsMouseDoubleClicked(ImGuiMouseButton.Left);
    
    var _labelX = _x + _pad;
    
    if (_sprite != undefined)
    {
        var _frame = (_mode == UI_TREE_ICON_TOGGLE && !_value) ? 1 : 0;
        var _alpha = (_mode == UI_TREE_ICON_NONE || _overIcon) ? 1 : 0.75;
        
        ImGuiSetCursorPos(_x + _pad, _y + (_rowHeight - _iconH) * 0.5);
        ImGuiImage(_sprite, _frame, c_white, _alpha, _iconW, _iconH);
        
        _labelX += _iconW + _pad * 2;
    }
    
    ImGuiSetCursorPos(_labelX, _y + (_rowHeight - ImGuiGetTextLineHeight()) * 0.5);
    ImGuiText(_label);
    
    ImGuiSetCursorPos(_x, _y + _rowHeight);
    ImGuiDummy(0, 0);
    
    __UISetWidgetState(_result.iconClicked, _result.iconClicked, false, _result.rightClicked);
    
    ImGuiPopID();
    
    return _result;
}