// Feather disable all

function CmdrTaskSetStartHandler(_onStart)
{
    static _system = __CmdrSystem();
    _system.__taskStartHandler = _onStart;
}