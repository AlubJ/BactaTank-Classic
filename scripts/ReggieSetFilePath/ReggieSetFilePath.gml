// Feather disable all

function ReggieSetFilePath(_filepath)
{
    static _system = __ReggieSystem();
    
    with (_system)
    {
        if (!is_string(_filepath) || _filepath == "")
        {
            __ReggieError($"Filepath must be a string and not empty.");
        }
        
        __configFile = _filepath;
    }
}