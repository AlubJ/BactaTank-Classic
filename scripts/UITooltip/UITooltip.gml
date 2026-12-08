// Feather disable all

///
/// Tooltip for the previous item
///
function UITooltip(_text)
{
    static _system = __UISystem();
    
    if (!_system.__tooltips || _text == "")
    {
        return;
    }
    
    if (ImGuiIsItemHovered(ImGuiHoveredFlags.DelayShort))
    {
        ImGuiBeginTooltip();
        ImGuiPushTextWrapPos(450);
        ImGuiTextUnformatted(_text);
        ImGuiPopTextWrapPos();
        ImGuiEndTooltip();
    }
}