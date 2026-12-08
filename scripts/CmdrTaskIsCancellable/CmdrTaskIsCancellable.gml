// Feather disable all

function CmdrTaskIsCancellable()
{
    static _system = __CmdrSystem();
    return _system.__task != undefined && _system.__task.cancellable;
}