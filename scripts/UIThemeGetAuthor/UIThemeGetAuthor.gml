// Feather disable all

///
/// Get a theme's author.
///
function UIThemeGetAuthor(_theme)
{
    static _system = __UISystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__themes, _theme))
        {
            __UIWarn($"Theme `{_theme}` does not exist or has not been loaded");
            return;
        }
        
        if (variable_struct_exists(__themes[$ _theme], "Author"))
        {
            return __themes[$ _theme][$ "Author"];
        }
        else
        {
            return "?";
        }
    }
}