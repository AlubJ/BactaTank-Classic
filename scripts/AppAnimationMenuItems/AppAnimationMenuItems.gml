// Feather disable all

function AppPreviewMenuItems()
{
    var _open = BactaModelIsOpen();
    var _active = (AppPreviewGetActive() != undefined);
    
    if (ImGuiMenuItem("Open Animation...", CutterBindGet("preview.open"), undefined, _open))
    {
        CmdrCommandRun("preview.open");
    }
    
    if (ImGuiMenuItem("Open Animation Folder...", CutterBindGet("preview.open.folder"), undefined, _open))
    {
        CmdrCommandRun("preview.open.folder");
    }
    
    ImGuiSeparator();
    
    if (ImGuiMenuItem(AppPreviewIsPlaying() ? "Pause" : "Play", CutterBindGet("preview.play.toggle"), undefined, _active))
    {
        CmdrCommandRun("preview.play.toggle");
    }
    
    if (ImGuiMenuItem("Stop", CutterBindGet("preview.stop"), undefined, _active))
    {
        CmdrCommandRun("preview.stop");
    }
    
    if (ImGuiMenuItem("Previous Frame", CutterBindGet("preview.frame.previous"), undefined, _active))
    {
        CmdrCommandRun("preview.frame.previous");
    }
    
    if (ImGuiMenuItem("Next Frame", CutterBindGet("preview.frame.next"), undefined, _active))
    {
        CmdrCommandRun("preview.frame.next");
    }
    
    ImGuiSeparator();
    
    if (ImGuiMenuItem("Record...", CutterBindGet("preview.record"), undefined, BactaModelIsOpen()))
    {
        CmdrCommandRun("preview.record");
    }
    
    ImGuiSeparator();
    
    if (ImGuiMenuItem("Clear Animations", CutterBindGet("preview.clear"), undefined, array_length(AppPreviewGetEntries()) > 0))
    {
        CmdrCommandRun("preview.clear");
    }
}