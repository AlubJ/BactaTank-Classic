// Feather disable all

function AppTemplatesLoad()
{
    static _system = __AppSystem();
    
    var _directory = StashDirectoryGet("templates");
    
    if (!directory_exists(_directory))
    {
        directory_create(_directory);
    }
    
    var _files = StashFindFiles(_directory, [ "*.ghg", "*.bmodel" ], fa_none, 0);
    
    array_sort(_files, true);
    
    with (_system)
    {
        __templates = _files;
    }
}