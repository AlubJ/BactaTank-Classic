// Feather disable all

///
/// Get a list of all the themes sorted alphabetically.
///
function UIThemesGet()
{
    static _system = __UISystem();
    
    with (_system)
    {
        var _return = variable_struct_get_names(__themes);
        array_sort(_return, true);
        return _return;
    }
}