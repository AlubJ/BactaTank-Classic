// Feather disable all

///
/// Get whether the window is minimized or not
///
function PaneGetMinimized()
{
    static _system = __PaneSystem();
    
    with (_system)
    {
        return __windowMinimized;
    }
}