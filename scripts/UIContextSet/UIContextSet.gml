// Feather disable all

///
/// Set a context
///
/// @param {String} name The name of the context
function UIContextSet(_name)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__contexts, _name))
        {
            __UIWarn($"Context `{_name}` does not exist");
            return;
        }
        
        if (__currentContext == _name) return;
        
        if (__currentContext != undefined)
        {
            var _windows = __contexts[$ __currentContext].windows;
            
            for (var _i = 0; _i < array_length(_windows); _i++)
            {
                __UIWindowDeinit(_windows[_i]);
            }
        }
        
        __currentContext = _name;
        __activeWindow = undefined;
    }
}