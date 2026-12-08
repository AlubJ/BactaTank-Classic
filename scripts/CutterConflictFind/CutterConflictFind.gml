// Feather disable all

///
/// Find the shortcuts that a bind would have a conflict with.
///
/// @param {String} bind The bind to check
/// @param {String} [scope] The scope the bind is for
/// @param {String} [ignoreName] A shortcut in that scope to skip
function CutterConflictFind(_bind, _scope = "global", _ignoreName = undefined)
{
    static _system = __CutterSystem();
    
    var _clashes = [  ];
    var _normal = __CutterBindNormalize(_bind);
    
    if (_normal == undefined || _normal == "")
    {
        return _clashes;
    }
    
    with (_system)
    {
        var _scopes = variable_struct_get_names(__shortcutScopes);
        
        var _i = 0;
        repeat (array_length(_scopes))
        {
            var _other = _scopes[_i];
            
            if (_other != _scopes && _other != "global" && _scopes != "global")
            {
                continue;
            }
            
            var _shortcuts = __shortcutScopes[$ _other];
            var _names = variable_struct_get_names(_shortcuts);
            
            var _j = 0;
            repeat (array_length(_names))
            {
                if (_other == _scopes && _names[_j] == _ignoreName)
                {
                    continue;
                }
                
                var _shortcut = _shortcuts[$ _names[_j]];
                
                if (_shortcut.bind == _normal)
                {
                    array_push(_clashes, { name: _shortcut.name, context: _other, bind: _shortcut.bind });
                }
                
                _j++;
            }
            
            _i++;
        }
    }
    
    return _clashes;
}