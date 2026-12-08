// Feather disable all

function CmdrRedoGetName()
{
    static _system = __CmdrSystem();
    
    return (_system.__position < array_length(_system.__history)) ? _system.__history[_system.__position].command : undefined;
}