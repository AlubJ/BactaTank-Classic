// Feather disable all

function UIDropIsActive()
{
    static _state = __UIDropState();
    return _state.hovering || _state.dropped;
}