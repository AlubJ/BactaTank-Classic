// Feather disable all

function UIRowSlider(_label, _value, _min, _max, _format = "%.3f", _default = undefined, _flags = ImGuiSliderFlags.None)
{
    __UIRowBegin(_label, _default != undefined);
    
    var _new = ImGuiSliderFloat("##v", _value, _min, _max, _format, _flags | ImGuiSliderFlags.AlwaysClamp);
    var _edited = ImGuiIsItemEdited();
    var _committed = ImGuiIsItemDeactivatedAfterEdit();
    
    return __UIRowEnd(_new, _edited, _committed, _default);
}