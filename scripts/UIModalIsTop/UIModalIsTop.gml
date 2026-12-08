// Feather disable all

function UIModalIsTop()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _count = array_length(__modalStack);
        
        if (__currentModal == undefined || _count == 0)
        {
            return false;
        }
        
        return (__modalStack[_count - 1] == __currentModal);
    }
}