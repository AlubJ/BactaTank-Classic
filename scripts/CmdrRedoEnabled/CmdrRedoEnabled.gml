// Feather disable all

function CmdrRedoEnabled()
{
    static _system = __CmdrSystem();
    
    return _system.__task == undefined && _system.__position < array_length(_system.__history);
}