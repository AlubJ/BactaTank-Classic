// Feather disable all

function UIRowValue(_label, _text)
{
    __UIRowBegin(_label, false);
    
    ImGuiInputText("##v", string(_text), ImGuiInputTextFlags.ReadOnly);
    
    return __UIRowEnd(_text, false, false, undefined);
}