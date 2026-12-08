// Feather disable all

///
/// Get the bind of the passed in shortcut.
///
/// @param {String} name The name of the shortcut.
/// @param {String} scope The scope to add this shortcut in.

function CutterBindGet(_name, _scope = "global")
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__shortcutScopes, _scope))
        {
            return "";
        }
        
        if (!variable_struct_exists(__shortcutScopes[$ _scope], _name))
        {
            return "";
        }
        
        return __shortcutScopes[$ _scope][$ _name].bind;
    }
}