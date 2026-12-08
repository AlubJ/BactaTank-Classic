// Feather disable all

function AppPreviewIsEntryActive(_entry)
{
    var _active = AppPreviewGetActive();
    
    return (_active != undefined && _entry.animation == _active.animation && _entry.blend == _active.blend);
}