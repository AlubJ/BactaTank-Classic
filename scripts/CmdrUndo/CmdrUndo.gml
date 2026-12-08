// Feather disable all

function CmdrUndo()
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        if (__task != undefined || __position <= 0)
        {
            return false;
        }
        
        __position--;
        __history[__position].memento.swap();
        
        return true;
    }
}