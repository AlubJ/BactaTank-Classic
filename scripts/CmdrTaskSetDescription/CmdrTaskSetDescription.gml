// Feather disable all

function CmdrTaskSetDescription(_text)
{
    static _system = __CmdrSystem();
    
    if (_system.__task != undefined)
    {
        _system.__task.description = _text;
    }
}