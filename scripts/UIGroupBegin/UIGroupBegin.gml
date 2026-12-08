// Feather disable all

function UIGroupBegin(_name)
{
    var _indent = ImGuiGetCursorPosX() - ImGuiGetCursorStartPosX();
    
    if (_indent > 0)
    {
        ImGuiUnindent(_indent);
    }
    
    ImGuiSeparatorText(_name);
    
    if (_indent > 0)
    {
        ImGuiIndent(_indent);
    }
    
    ImGuiPushID(_name);
}