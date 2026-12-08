// Feather disable all

function CmdrTaskGetTitle()
{
    static _system = __CmdrSystem();
    return (_system.__task != undefined) ? _system.__task.title : "";
}