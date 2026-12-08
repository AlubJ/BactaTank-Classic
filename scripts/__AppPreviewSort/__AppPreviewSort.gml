// Feather disable all

/// @ignore
function __AppPreviewSort()
{
    static _system = __AppPreviewSystem();
    
    array_sort(_system.__entries, function (_a, _b)
    {
        return (_a.name < _b.name) ? -1 : ((_a.name > _b.name) ? 1 : 0);
    });
}