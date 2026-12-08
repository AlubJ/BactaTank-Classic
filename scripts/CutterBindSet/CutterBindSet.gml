// Feather disable all

///
/// Rebind a shortcut in the registry
///
/// @param {String} name The name of the shortcut.
/// @param {String} bind The new bind of the shortcut. ("Ctrl+Alt+Del").
/// @param {String} scope The scope of the shortcut.

function CutterBindSet(_name, _bind, _scope = "global", _force = false)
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
        
        var _normal = __CutterBindNormalize(_bind);
        
        if (_normal == undefined)
        {
            __CutterWarn($"Bind `{_bind}` is invalid.");
            return false;
        }
        
        var _conflicts = CutterConflictFind(_normal, _scope, _name);
        
        if (array_length(_conflicts) > 0)
        {
            if (!_force)
            {
                return false;
            }
            
            var _i = 0;
            repeat (array_length(_conflicts))
            {
                __shortcutScopes[$ _conflicts[_i].scope][$ _conflicts[_i].name].bind = "";
                _i++;
            }
        }
        
        __shortcutScopes[$ _scope][$ _name].bind = _normal;
        
        return true;
    }
}