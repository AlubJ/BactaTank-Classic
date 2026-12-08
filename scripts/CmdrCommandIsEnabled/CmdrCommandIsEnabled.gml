// Feather disable all

///
/// Whether a command can run.
///
function CmdrCommandIsEnabled(_command)
{
    static _system = __CmdrSystem();
    
    with (_system)
    {
        var _entry = __commands[$ _command];
        
        if (_entry == undefined)
        {
            return false;
        }
        
        if (__task != undefined && !_entry.allowDuringTask)
        {
            return false;
        }
        
        return !is_callable(_entry.enabled) || _entry.enabled();
    }
}