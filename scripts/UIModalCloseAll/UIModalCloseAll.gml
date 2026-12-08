// Feather disable all

/// 
/// Close all modals that are currently open.
///
function UIModalCloseAll()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _i = 0;
        repeat (array_length(__modalStack))
        {
            __modalStack[_i].closeRequested = true;
            _i++;
        }
    }
}