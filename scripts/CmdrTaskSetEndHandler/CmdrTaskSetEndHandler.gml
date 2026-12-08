// Feather disable all

function CmdrTaskSetEndHandler(_onEnd)
{
    static _system = __CmdrSystem();
    _system.__taskEndHandler = _onEnd;
}