// Feather disable all

function __CutterTrace()
{
    var _string = "[Cutter] ";
    
    var _i = 0;
    repeat(argument_count)
    {
        _string += argument[_i];
        ++_i;
    }
    
    LaunchLog(_string);
    
    return _string;
}