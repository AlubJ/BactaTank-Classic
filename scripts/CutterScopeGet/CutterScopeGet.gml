// Feather disable all

///
/// Get the current scope that cutter will detect shortcuts in.
///
function CutterScopeGet()
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        return __currentScope;
    }
}