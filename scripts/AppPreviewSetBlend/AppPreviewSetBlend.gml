// Feather disable all

function AppPreviewSetBlend(_blend)
{
    var _active = AppPreviewGetActive();
    
    __AppPreviewSetSelection((_active != undefined) ? _active.animation : undefined, _blend, false);
}