// Feather disable all

///
/// Set the current scope that cutter will detect shortcuts in.
///
/// @param {String} scope The scope name to detect for. Set as `undefined` to only use the global scope.
function CutterScopeSet(_scope)
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        __currentScope = _scope;
    }
}