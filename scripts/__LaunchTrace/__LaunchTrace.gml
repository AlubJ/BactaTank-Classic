// Feather disable all

/// @ignore
function __LaunchTrace()
{
    var _string = "Launch: ";
    
    var _i = 0;
    repeat(argument_count)
    {
        _string += argument[_i];
        ++_i;
    }
    
    show_debug_message(_string);
    
    return _string;
}