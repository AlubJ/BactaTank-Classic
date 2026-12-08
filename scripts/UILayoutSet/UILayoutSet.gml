// Feather disable all

function UILayoutSet(_ini)
{
    static _system = __UISystem();
    
    if (is_string(_ini) && _ini != "")
    {
        _system.__layoutPending = _ini;
    }
}