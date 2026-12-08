// Feather disable all

function CmdrStateGetID()
{
    static _system = __CmdrSystem();
    
    return (_system.__position > 0) ? _system.__history[_system.__position - 1].id : 0;
}