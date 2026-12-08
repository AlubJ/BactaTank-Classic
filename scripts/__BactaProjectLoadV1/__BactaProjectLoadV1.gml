// Feather disable all

function __BactaProjectLoadV1(_struct, _file)
{
    static _system = __BactaSystem();
    
    with (_system)
    {
        var _project = __BactaProjectCreateDefault();
        
        if (is_string(_struct[$ "name"])) _project.name = _struct.name;
        
        var _game = _struct[$ "game"];
        
        if (!is_real(_game) || _game < BACTA_GAME_TCS || _game > BACTA_GAME_LB1)
        {
            __BactaError($"Project game \"{_game}\" is invalid.");
        }
        
        _project.game = _game;
        _project.file = _file;
        _project.directory = filename_dir(_file);
        
        __project = _project;
        
        StashDirectoryAdd("projectCache", _project.cacheDirectory);
    }
}