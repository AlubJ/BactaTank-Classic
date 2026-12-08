// Feather disable all

///
/// Set the callback that is used when the minimize button is clicked or if a command to minimize the window is triggered
///
/// @param {Function} callback The callback to trigger
function PaneSetMinimizeCallback(_callback)
{
    static _system = __PaneSystem();
    
    with (_system)
    {
        if (!is_callable(_callback))
        {
            __PaneError("The callback must be a function");
        }
        
        __windowMinimizeCallback = _callback;
    }
}