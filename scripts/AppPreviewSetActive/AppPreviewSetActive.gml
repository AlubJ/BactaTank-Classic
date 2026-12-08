// Feather disable all

function AppPreviewSetActive(_entry)
{
    if (_entry == undefined)
    {
        __AppPreviewSetSelection(undefined, undefined, true);
        return;
    }
    
    __AppPreviewSetSelection(_entry.animation, _entry.blend, true);
}