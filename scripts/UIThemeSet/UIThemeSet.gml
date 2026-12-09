// Feather disable all

///
/// Set a theme to the UI
///
/// @param {String} theme The theme name
function UIThemeSet(_name)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__themes, _name))
        {
            //__UIWarn($"Theme `{_name}` does not exist or has not been loaded");
            return;
        }
        
        __pendingTheme = _name;
    }
}