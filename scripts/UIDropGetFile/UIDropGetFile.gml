// Feather disable all

function UIDropGetFile()
{
    static _state = __UIDropState();
    return (array_length(_state.files) > 0) ? _state.files[0] : "";
}