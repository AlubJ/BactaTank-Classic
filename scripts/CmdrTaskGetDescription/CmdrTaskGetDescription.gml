// Feather disable all

///
/// The current step's desc.
///
function CmdrTaskGetDescription()
{
    static _system = __CmdrSystem();
    return (_system.__task != undefined) ? _system.__task.description : "";
}