// Feather disable all

function UIContextGetCurrent()
{
    static _system = __UISystem();
    
    return _system.__currentContext;
}