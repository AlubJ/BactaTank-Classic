// Feather disable all

///
/// Checkbox widget.
///
function UIRowCheckbox(_label, _value, _default = undefined)
{
    __UIRowBegin(_label, _default != undefined);
    
    var _new = ImGuiCheckbox("##v", _value);
    var _edited = ImGuiIsItemEdited();
    
    return __UIRowEnd(_new, _edited, _edited, _default);
}