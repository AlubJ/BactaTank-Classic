// Feather disable all

///
/// Get a file loaded using a handler.
///
function StashFileGet(_name)
{
    static _system = __StashSystem();
    
    if (!is_string(_name))
    {
        __StashError($"Name must be a string.");
    }
    
    with (_system)
    {
        if (!variable_struct_exists(__files, _name))
        {
            __StashError($"File with name `{_name}` does not exist.");
        }
        
        return __files[$ _name];
    }
}