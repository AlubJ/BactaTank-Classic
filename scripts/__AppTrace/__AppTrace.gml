// Feather disable all

function __AppTrace()
{
    var _string = "[App] ";
    
    var _i = 0;
    repeat (argument_count)
    {
        _string += string(argument[_i]);
        ++_i;
    }
    
    LaunchLog(_string);
    
    return _string;
}