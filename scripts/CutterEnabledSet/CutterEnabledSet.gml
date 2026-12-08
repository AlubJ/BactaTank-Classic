// Feather disable all

///
/// Whether to enable or disable the shortcut detector.
///
/// @param {Bool} enabled Whether enabled or disabled.
function CutterEnabledSet(_enabled)
{
    static _system = __CutterSystem();
    
    with (_system)
    {
        __detectionEnabled = _enabled;
    }
}