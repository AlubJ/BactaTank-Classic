// Feather disable all

///
/// Export all binds used in all scopes to a struct that can be saved to a config file.
///
function CutterBindsExport()
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        var _struct = {  };
        
        var _scopes = variable_struct_get_names(__shortcutScopes);
        
        var _i = 0;
        repeat (array_length(_scopes))
        {
            _struct[$ _scopes[_i]] = { };
            
            var _binds = variable_struct_get_names(__shortcutScopes[$ _scopes[_i]]);
            
            var _j = 0;
            repeat (array_length(_binds))
            {
                _struct[$ _scopes[_i]][$ _binds[_j]] = __shortcutScopes[$ _scopes[_i]][$ _binds[_j]].bind;
                _j++;
            }
            
            _i++;
        }
        
        return _struct;
    }
}