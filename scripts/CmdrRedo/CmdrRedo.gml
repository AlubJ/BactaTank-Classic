// Feather disable all

function CmdrRedo()
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        if (__task != undefined || __position >= array_length(__history))
        {
            return false;
        }
        
        __history[__position].memento.swap();
        __position++;
        
        return true;
    }
}