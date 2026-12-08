// Feather disable all

function __CutterRun(_shortcut)
{
    static _system = __CutterSystem();
    
    if (is_callable(_shortcut.callback))
    {
        _shortcut.callback();
    }
    else if (_system.__cmdrExists)
    {
        CmdrCommandRun(_shortcut.name);
    }
}