// Feather disable all

///
/// Combo row.
///
function UIRowCombo(_label, _index, _items, _default = undefined)
{
    __UIRowBegin(_label, _default != undefined);
    
    var _new = _index;
    var _preview = (_index >= 0 && _index < array_length(_items)) ? _items[_index] : "---";
    
    if (ImGuiBeginCombo("##v", _preview, ImGuiComboFlags.None))
    {
        var _i = 0;
        
        repeat (array_length(_items))
        {
            if (_items[_i] == "")
            {
                _i++;
                continue;
            }
            
            ImGuiPushID(_i);
            
            if (ImGuiSelectable(_items[_i], _index == _i))
            {
                _new = _i;
            }
            
            ImGuiPopID();
            
            _i++;
        }
        
        ImGuiEndCombo();
    }
    
    var _edited = (_new != _index);
    
    return __UIRowEnd(_new, _edited, _edited, _default);
}