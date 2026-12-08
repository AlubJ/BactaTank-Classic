/// @ignore
function __AppDebugCmdr()
{
    ImGuiSeparatorText("Task");
    
    if (CmdrTaskIsRunning())
    {
        ImGuiText(CmdrTaskGetTitle());
        ImGuiTextDisabled(CmdrTaskGetDescription());
        ImGuiProgressBar(CmdrTaskGetProgress(), -1, 0);
    }
    else
    {
        ImGuiTextDisabled("No task running");
    }
    
    ImGuiSeparatorText("History");
    
    __AppDebugValues("##cmdrHistory", {
        undo: CmdrUndoEnabled() ? CmdrUndoGetName() : undefined,
        redo: CmdrRedoEnabled() ? CmdrRedoGetName() : undefined,
    }, [ "undo", "redo" ]);
}