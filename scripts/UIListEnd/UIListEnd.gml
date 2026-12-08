// Feather disable all

function UIListEnd()
{
    static _state = __UIListState();
    
    if (_state.label != "")
    {
        ImGuiSpacing();
        ImGuiBeginDisabled(!_state.enabled);
        _state.result.added = ImGuiButton(_state.label, ImGuiGetContentRegionAvailX());
        ImGuiEndDisabled();
        ImGuiSpacing();
    }
    
    ImGuiPopID();
    
    _state.result.reorder = _state.reorder;
    _state.result.removed = _state.removed;
    _state.list = undefined;
    
    return _state.result;
}