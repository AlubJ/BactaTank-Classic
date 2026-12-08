// Feather disable all

///
/// Run a command. Returns whether it ran.
///
/// @param {String} command
/// @param {Array} [args] Passed to the command
function CmdrCommandRun(_command, _args = undefined)
{
    static _system = __CmdrSystem();
    
    if (!is_string(_command))
    {
        __CmdrError("Command must be a string.");
        return false;
    }
    
    with (_system)
    {
        var _entry = __commands[$ _command];
        
        if (_entry == undefined)
        {
            __CmdrError($"Command `{_command}` has not been registered.");
            return false;
        }
        
        if (!CmdrCommandIsEnabled(_command)) return false;
        
        var _run = _entry.run;
        var _result = is_array(_args) ? method_call(_run, _args) : _run();
        
        if (is_struct(_result) && is_callable(_result[$ "swap"]))
        {
            __CmdrHistoryPush(_command, _result);
        }
        
        return true;
    }
}