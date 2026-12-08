// Feather disable all

function __UIRowBegin(_label, _hasDefault, _rightReserve = 0)
{
    static _system = __UISystem();
    
    with (_system)
    {
        ImGuiPushID(_label);
        
        __rowDisabled = (__readOnlyDepth > 0);
        
        ImGuiAlignTextToFramePadding();
        ImGuiText(_label);
        
        __rowRightClicked = ImGuiIsItemClicked(ImGuiMouseButton.Right);
        __rowResetRequested = _hasDefault && !__rowDisabled && ImGuiIsItemHovered() && ImGuiIsMouseDoubleClicked(ImGuiMouseButton.Left);
        
        if (_hasDefault && !__rowDisabled)
        {
            UITooltip("Double-click to reset to default");
        }
        
        ImGuiSameLine(__formLabelWidth);
        
        if (__rowDisabled)
        {
            ImGuiBeginDisabled(true);
        }
        
        ImGuiSetNextItemWidth((_rightReserve > 0) ? -_rightReserve : -1);
    }
}