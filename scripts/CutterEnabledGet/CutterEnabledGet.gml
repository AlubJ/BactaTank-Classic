// Feather disable all

///
/// Get whether the shortcut detector is enabled or disabled.
///
function CutterEnabledGet()
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        return __detectionEnabled;
    }
}