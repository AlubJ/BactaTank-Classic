// Feather disable all

///
/// Add a file hander for loading files.
///
function StashHandlerAdd(_ext, _loadMethod)
{
    static _system = __StashSystem();
    
    if (!is_string(_ext))
    {
        __StashError($"File extension must be a string.");
    }
    
    if (!is_callable(_loadMethod))
    {
        __StashError($"Load method must be a function.");
    }
    
    with (_system)
    {
        if (variable_struct_exists(__fileHandlers, _ext))
        {
            __StashError($"File handler for extension `{_ext}` already exists.");
        }
        
        __fileHandlers[$ _ext] = _loadMethod;
    }
}