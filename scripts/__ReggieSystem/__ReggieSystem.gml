// Feather disable all
__ReggieSystem();

function __ReggieSystem()
{
    static _system = undefined;
    if (_system != undefined) return _system;
    
    _system = {  };
    with (_system)
    {
        __configDefinitions = {  };
        __config = {  };
        
        __configFile = "config.json";
        __raw = {  };
    }
    
    return _system;
}