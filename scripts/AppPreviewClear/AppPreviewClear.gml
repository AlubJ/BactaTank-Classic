// Feather disable all

function AppPreviewClear()
{
    static _system = __AppPreviewSystem();
    
    _system.__entries = [  ];
    AppPreviewSetActive(undefined);
}