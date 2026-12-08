// Feather disable all

///
/// Check if a file is loaded
///
function StashFileIsLoaded(_name)
{
    static _system = __StashSystem();
    
    if (!is_string(_name))
    {
        __StashError($"Name must be a string.");
    }
    
    with (_system)
    {
        return variable_struct_exists(__files, _name);
    }
}