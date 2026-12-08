// Feather disable all

///
/// Returns back a struct filled with an array of `scopes`, and the scopes themselves which contain arrays of binds.
///
function CutterBindGetNames()
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        var _return = {  };
        
        _return[$ "scopes"] = variable_struct_get_names(__shortcutScopes);
        array_sort(_return[$ "scopes"], true);
        
        var _i = 0;
        repeat (array_length(_return[$ "scopes"]))
        {
            _return[$ _return[$ "scopes"][_i]] = variable_struct_get_names(__shortcutScopes[$ _return[$ "scopes"][_i]]);
            array_sort(_return[$ _return[$ "scopes"][_i]], true);
            
            _i++;
        }
        
        return _return;
    }
}