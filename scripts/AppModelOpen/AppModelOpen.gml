// Feather disable all

function AppModelOpen(_path, _template = false)
{
    if (!file_exists(_path))
    {
        UIMessage("Couldn't open model", $"{_path} couldn't be found.");
        return;
    }
    
    var _open = method({ path: _path, template: _template }, function ()
    {
        if (string_lower(StashFilenameExt(path)) == ".bmodel")
        {
            AppModelLoad(path, template);
        }
        else
        {
            AppModelImport(path, template);
        }
    });
    
    if (BactaModelIsDirty())
    {
        UIConfirm("Unsaved changes", "The open model has unsaved changes. Open anyway?", _open, undefined, "Open", "Cancel");
        return;
    }
    
    _open();
}