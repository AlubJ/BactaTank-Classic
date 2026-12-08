// Feather disable all

///
/// Drag float widget.
///
function UIRowFloat(_label, _value, _speed = 1, _min = 0, _max = 0, _format = "%.3f", _default = undefined)
{
    __UIRowBegin(_label, _default != undefined);
    
    var _new = ImGuiDragFloat("##v", _value, _speed, _min, _max, _format);
    var _edited = ImGuiIsItemEdited();
    var _committed = ImGuiIsItemDeactivatedAfterEdit();
    
    if (_max > _min)
    {
        _new = clamp(_new, _min, _max);
    }
    
    return __UIRowEnd(_new, _edited, _committed, _default);
}