// Feather disable all

function UIToggleItem(_label, _value, _icon = undefined, _tooltip = "")
{
    var _clicked = false;
    
    if (_icon == undefined)
    {
        _clicked = ImGuiSelectable(_label, _value, ImGuiSelectableFlags.DontClosePopups);
        UITooltip(_tooltip);
    }
    else
    {
        var _sprite = UIIconGet(_icon);
        var _w = sprite_get_width(_sprite);
        var _h = sprite_get_height(_sprite);
        var _pad = 12;
        
        var _rowHeight = max(ImGuiGetTextLineHeight(), _h);
        var _x = ImGuiGetCursorPosX();
        var _y = ImGuiGetCursorPosY();
        
        _clicked = ImGuiSelectable($"##{_label}", false, ImGuiSelectableFlags.DontClosePopups, 0, _rowHeight);
        UITooltip(_tooltip);
        
        ImGuiSetCursorPos(_x, _y + (_rowHeight - _h) * 0.5);
        ImGuiImage(_sprite, _value, c_white, 1, _w, _h);
        
        ImGuiSetCursorPos(_x + _w + _pad, _y + (_rowHeight - ImGuiGetTextLineHeight()) * 0.5);
        ImGuiText(_label);
        
        ImGuiSetCursorPos(_x, _y + _rowHeight);
        ImGuiDummy(0, 0);
    }
    
    __UISetWidgetState(_clicked, _clicked);
    
    return _clicked ? !_value : _value;
}