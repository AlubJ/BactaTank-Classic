// Feather disable all

///
/// Add a new shortcut to the shortcuts registry
///
/// @param {String} name The name of the shortcut.
/// @param {String} commonName The common name of the shortcut.
/// @param {String} bind The bind of the shortcut. ("Ctrl+Alt+Del").
/// @param {Function} callback The callback of the shortcut.
/// @param {String} scope The scope to add this shortcut in.

function CutterBindAdd(_name, _commonName, _bind, _callback, _scope = "global")
{
    static _system = __CutterSystem();
    
    var _normal = __CutterBindNormalize(_bind);
    
    if (_normal == undefined)
    {
        __CutterError($"Shortcut `{_name}` has an invalid bind `{_bind}`.");
        return false;
    }
    
    if (!is_callable(_callback))
    {
        if (!_system.__cmdrExists)
        {
            __CutterError($"Shortcut `{_name}` needs a callback because Cmdr is not in the project.");
            return false;
        }
        
        if (!CmdrCommandExists(_name))
        {
            __CutterError($"Shortcut `{_name}` has no callback and there is no Cmdr command with that name.");
            return false;
        }
    }
    
    var _conflicts = CutterConflictFind(_normal, _scope, _name);
    
    if (array_length(_conflicts) > 0)
    {
        __CutterError($"Shortcut `{_name}` ({_normal}) clashes with `{_conflicts[0].name}` in scope `{_conflicts[0].scope}`.");
        return false;
    }
    
    with (_system)
    {
        if (!variable_struct_exists(__shortcutScopes, _scope))
        {
            __shortcutScopes[$ _scope] = {};
        }
        
        __shortcutScopes[$ _scope][$ _name] = {
            name: _name,
            commonName: _commonName,
            bind: _normal,
            defaultBind: _normal,
            callback: _callback,
            scope: _scope,
        };
    }
    
    return true;
}