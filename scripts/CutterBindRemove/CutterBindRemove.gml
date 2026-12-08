// Feather disable all

///
/// Remove a new shortcut from the shortcuts registry
///
/// @param {String} name The name of the shortcut.
/// @param {String} scope The scope of the shortcut.

function CutterBindRemove(_name, _scope = "global")
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        if (!variable_struct_exists(__shortcutScopes, _scope))
        {
            __CutterError($"Scope `{_scope}` does not exist.");
        }
        
        if (!variable_struct_exists(__shortcutScopes[$ _scope], _name))
        {
            __CutterError($"Shortcut `{_name}` in scope `{_scope}` does not exist.");
        }
        
        variable_struct_remove(__shortcutScopes[$ _scope], _name);
    }
}