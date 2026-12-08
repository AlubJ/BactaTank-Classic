// Feather disable all

function UITreeGroupEnd(_dropAccept = false)
{
    static _state = __UITreeState();
    var _result = _state.result;
    
    _result.reorder = undefined;
    _result.drop = undefined;
    _result.rightClicked = _state.rightClicked;
    _state.rightClicked = false;
    
    if (_state.group != undefined)
    {
        ImGuiTreePop();
        
        _result.reorder = _state.reorder;
        
        _state.group = undefined;
        _state.reorder = undefined;
        _state.itemHeight = 0;
    }
    
    if (_dropAccept)
    {
        var _id = $"tree:{_state.current}";
        var _x1 = ImGuiGetWindowPosX();
        var _x2 = _x1 + ImGuiGetWindowWidth();
        var _y1 = _state.dropTop;
        var _y2 = ImGuiGetCursorScreenPosY();
        
        if (UIDropIsTarget(_id))
        {
            if (_state.dropInsert >= 0)
            {
                UIDropHighlightLine(_x1 + 4, _x2 - 4, _state.dropLineY);
            }
            else
            {
                UIDropHighlightRect(_x1 + 1, _y1, _x2 - 1, _y2);
            }
        }
        
        _result.drop = UIDropTarget(_id, 20, { index: _state.dropInsert }, _x1, _y1, _x2, _y2);
    }
    
    return _result;
}