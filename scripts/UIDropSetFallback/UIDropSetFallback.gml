// Feather disable all

function UIDropSetFallback(_callback)
{
    static _state = __UIDropState();
    _state.fallback = _callback;
}