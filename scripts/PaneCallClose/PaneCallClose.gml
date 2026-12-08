// Feather disable all

///
/// Perform the close command. Hooked commands are never performed automatically, so call this once your own code has decided the window should close.
///
function PaneCallClose()
{
    return __PaneCallClose();
}