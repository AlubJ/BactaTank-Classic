// Feather disable all

///
/// Register a command.
///
/// @param {String} command The name
/// @param {Function} method The command. Return a memento ({ swap, destroy? }) to create an undo state.
/// @param {Struct} [options] { enabled: function() -> bool, allowDuringTask: bool }
function CmdrCommandAdd(_command, _method, _options = undefined)
{
    static _system = __CmdrSystem();
    
    if (!is_string(_command))
    {
        __CmdrError("Command must be a string.");
        return false;
    }
    
    if (!is_callable(_method))
    {
        __CmdrError("Method must be a method or function.");
        return false;
    }
    
    with (_system)
    {
        if (variable_struct_exists(__commands, _command))
        {
            __CmdrError($"Command `{_command}` has already been registered.");
            return false;
        }
        
        var _opt = is_struct(_options) ? _options : {  };
        
        __commands[$ _command] = {
            name: _command,
            run: _method,
            enabled: _opt[$ "enabled"],
            allowDuringTask: _opt[$ "allowDuringTask"] ?? false,
        };
    }
    
    return true;
}