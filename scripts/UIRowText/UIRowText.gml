// Feather disable all

///
/// Text input widget.
///
function UIRowText(_label, _value, _default = undefined, _flags = ImGuiInputTextFlags.None)
{
    __UIRowBegin(_label, _default != undefined);
    
    var _new = ImGuiInputText("##v", string(_value), _flags);
    
    return __UIRowEnd(_new, ImGuiIsItemEdited(), ImGuiIsItemDeactivatedAfterEdit(), _default);
}