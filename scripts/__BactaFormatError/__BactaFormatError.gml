// Feather disable all

function __BactaFormatError(_error)
{
    var _return = _error.message + "\n";
    
    if (variable_struct_exists(_error, "line"))
    {
        _return += "--------------------------------------------------------------------------------\n";
        _return += $"Long message: {_error.longMessage}\n";
        _return += $"Script: {_error.script}\n";
        _return += $"Line: {_error.line}\n";
        _return += "--------------------------------------------------------------------------------\n";
        _return += "Stack:\n";
        
        var _stackLength = array_length(_error.stacktrace);
        
        var _i = 0;
        repeat (_stackLength)
        {
            _return += $"{_error.stacktrace[_i]}\n";
            _i++;
        }
    }
    
    return _return;
}