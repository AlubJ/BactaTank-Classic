// Feather disable all

function UIModalIsOpen()
{
    static _system = __UISystem();
    return _system.__modalOpen || array_length(_system.__modalQueue) > 0;
}