// Feather disable all

function UIMultiCombo(_id, _preview, _selected, _items, _width = 0)
{
    var _result = _selected;
    var _copied = false;
    var _count = min(array_length(_items), array_length(_selected));
    var _edited = false;
    
    if (_width != 0)
    {
        ImGuiSetNextItemWidth(_width);
    }
    
    if (ImGuiBeginCombo(_id, _preview, ImGuiComboFlags.None))
    {
        for (var _i = 0; _i < _count; _i++)
        {
            if (_items[_i] == "") continue;
            
            ImGuiPushID(_i);
            var _checked = ImGuiCheckbox(_items[_i], _result[_i]);
            ImGuiPopID();
            
            if (_checked != _result[_i])
            {
                if (!_copied)
                {
                    _result = variable_clone(_selected);
                    _copied = true;
                }
                
                _result[_i] = _checked;
                _edited = true;
            }
        }
        
        ImGuiEndCombo();
    }
    
    __UISetWidgetState(_edited, _edited);
    
    return _result;
}