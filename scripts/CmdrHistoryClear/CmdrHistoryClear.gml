// Feather disable all

///
/// Drop all history.
///
function CmdrHistoryClear()
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        while (array_length(__history) > 0)
        {
            __CmdrHistoryDispose(array_pop(__history));
        }
        
        __position = 0;
    }
}