// Feather disable all

function AppPreviewSetAnimation(_animation)
{
    var _active = AppPreviewGetActive();
    
    __AppPreviewSetSelection(_animation, (_active != undefined) ? _active.blend : undefined, false);
}