// Feather disable all

///
/// The command name of the state that undo would revert, or undefined.
///
function CmdrUndoGetName()
{
    static _system = __CmdrSystem();
    return (_system.__position > 0) ? _system.__history[_system.__position - 1].command : undefined;
}