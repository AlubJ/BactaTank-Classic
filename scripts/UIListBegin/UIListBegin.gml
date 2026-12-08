// Feather disable all

function UIListBegin(_id, _addLabel = "", _addEnabled = true)
{
    static _state = __UIListState();
    
    _state.list = _id;
    _state.reorder = undefined;
    _state.removed = -1;
    _state.label = _addLabel;
    _state.enabled = _addEnabled;
    _state.result.added = false;
    
    ImGuiPushID(_id);
}