// Feather disable all

///
/// Show a help marker with a tooltip.
///
function UIHelpMarker(_text)
{
    ImGuiSameLine();
    ImGuiTextDisabled("(?)");
    
    if (ImGuiIsItemHovered())
    {
        ImGuiBeginTooltip();
        ImGuiPushTextWrapPos(450);
        ImGuiTextUnformatted(_text);
        ImGuiPopTextWrapPos();
        ImGuiEndTooltip();
    }
}