// Feather disable all

///
/// Load a file using a handler.
///
function StashFileLoad(_name, _filepath)
{
    static _system = __StashSystem();
    
    if (!is_string(_name) || !is_string(_filepath))
    {
        __StashError($"Name and filepath must be a string.");
    }
    
    _filepath = StashDirectoryGetWorking() + _filepath;
    
    if (!file_exists(_filepath))
    {
        __StashError($"File `{_filepath}` does not exist.");
    }
    
    with (_system)
    {
        var _ext = StashFilenameExt(_filepath);
        
        if (!variable_struct_exists(__fileHandlers, _ext))
        {
            __StashError($"No file handler set for extension `{_ext}`.");
        }
        
        if (variable_struct_exists(__files, _name))
        {
            __StashError($"File with name `{_name}` already exists.");
        }
        
        __files[$ _name] = __fileHandlers[$ _ext](_filepath);
    }
}