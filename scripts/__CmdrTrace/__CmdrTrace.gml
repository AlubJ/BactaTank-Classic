// Feather disable all

function __CmdrTrace()
{
    var _string = "[Cmdr] ";
    
    var _i = 0;
    repeat(argument_count)
    {
        _string += argument[_i];
        ++_i;
    }
    
    LaunchLog(_string);
    
    return _string;
}