// Feather disable all

///
/// Import binds from a struct into the registered shortcuts.
///
/// @param {Struct} bindStruct The bind struct that was exported using `CutterExportBinds`.
function CutterBindsImport(_bindStruct)
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        var _scopes = variable_struct_get_names(_bindStruct);
        
        var _i = 0;
        repeat (array_length(_scopes))
        {
            if (!variable_struct_exists(__shortcutScopes, _scopes[_i]))
            {
                _i++;
                continue;
            }
            
            var _binds = variable_struct_get_names(_bindStruct[$ _scopes[_i]]);
            
            var _j = 0;
            repeat (array_length(_binds))
            {
                if (variable_struct_exists(__shortcutScopes[$ _scopes[_i]], _binds[_j]))
                {
                    __shortcutScopes[$ _scopes[_i]][$ _binds[_j]].bind = _bindStruct[$ _scopes[_i]][$ _binds[_j]];
                }
                _j++;
            }
            
            _i++;
        }
    }
}