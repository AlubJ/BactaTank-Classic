// Feather disable all

function UIDropIsTarget(_id)
{
    static _state = __UIDropState();
    return (_state.target != undefined) && (_state.target == _id);
}