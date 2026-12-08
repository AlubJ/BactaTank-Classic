///
/// Initialise the window
///
function AppInitWindow()
{
    PaneSet(
        ReggieGet("window", "width"),
        ReggieGet("window", "height"),
        undefined,
        undefined,
        ReggieGet("window", "maximized"),
        true,
        true,
        1366,
        768
    );
    
    PaneSetCursor(cr_default);
    
    PaneHookClose();
    PaneSetCloseCallback(function () {
        if (BactaModelIsDirty())
        {
            UIConfirm("Unsaved changes", "Are you sure you want to quit?", AppClose, undefined, "Yes", "No");
        }
        else
        {
            AppClose();
        }
    })
}