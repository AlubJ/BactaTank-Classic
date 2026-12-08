// Feather disable all

function UITreeGroupBegin(_id, _label, _defaultOpen = true, _height = 0, _itemHeight = 0, _allowDrag = false)
{
    static _state = __UITreeState();
    
    _state.current = _id;
    _state.dropTop = ImGuiGetCursorScreenPosY();
    _state.dropInsert = -1;
    
    var _flags = ImGuiTreeNodeFlags.SpanFullWidth;
    if (_defaultOpen)
    {
        _flags |= ImGuiTreeNodeFlags.DefaultOpen;
    }
    
    if (_height > 0)
    {
        _flags |= ImGuiTreeNodeFlags.FramePadding;
        ImGuiPushStyleVar(ImGuiStyleVar.FramePadding, __UITreeFramePaddingX(), max(0, (_height - ImGuiGetFontSize()) * 0.5));
    }
    
    var _open = ImGuiTreeNodeEx($"{_label}###{_id}", _flags);
    
    _state.rightClicked = ImGuiIsItemClicked(ImGuiMouseButton.Right);
    
    if (_height > 0)
    {
        ImGuiPopStyleVar();
    }
    
    if (_open)
    {
        _state.group = _id;
        _state.itemHeight = _itemHeight;
        _state.allowDrag = _allowDrag;
    }
    
    return _open;
}