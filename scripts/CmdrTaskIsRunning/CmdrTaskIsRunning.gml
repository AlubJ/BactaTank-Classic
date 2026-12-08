// Feather disable all

function CmdrTaskIsRunning()
{
    static _system = __CmdrSystem();
    return _system.__task != undefined;
}