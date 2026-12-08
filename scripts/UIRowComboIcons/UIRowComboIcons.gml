// Feather disable all

function UIRowComboIcons(_label, _index, _items, _icons, _default = undefined)
{
    static __padding = [ 4, 3 ];
    
    __UIRowBegin(_label, _default != undefined);
    
    var _new = _index;
    var _valid = (_index >= 0 && _index < array_length(_items));
    var _framePadding = __UIStyleVec("FramePadding", __padding);
    var _rowHeight = ImGuiGetFrameHeight();
    
    var _open = ImGuiBeginCombo("##v", "", ImGuiComboFlags.None);
    
    var _frameX = ImGuiGetItemRectMinX();
    var _frameY = ImGuiGetItemRectMinY();
    
    if (_open)
    {
        var _i = 0;
        repeat (array_length(_items))
        {
            if (_items[_i] != "")
            {
                ImGuiPushID(_i);
                
                var _x = ImGuiGetCursorScreenPosX();
                var _y = ImGuiGetCursorScreenPosY();
                
                if (ImGuiSelectable("##item", _index == _i, ImGuiSelectableFlags.None, 0, _rowHeight))
                {
                    _new = _i;
                }
                
                __UIComboIconLabel(_x, _y, _rowHeight, (_i < array_length(_icons)) ? _icons[_i] : undefined, _items[_i]);
                
                ImGuiPopID();
            }
            
            _i++;
        }
        
        ImGuiEndCombo();
    }
    
    __UIComboIconLabel(_frameX + _framePadding[0], _frameY, _rowHeight, _valid && (_index < array_length(_icons)) ? _icons[_index] : undefined, _valid ? _items[_index] : "---");
    
    var _edited = (_new != _index);
    
    return __UIRowEnd(_new, _edited, _edited, _default);
}