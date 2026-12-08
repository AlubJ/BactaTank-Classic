// Feather disable all

function CmdrUndoEnabled()
{
    static _system = __CmdrSystem();
    return _system.__task == undefined && _system.__position > 0;
}